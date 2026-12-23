// SPDX-License-Identifier: Apache-2.0
//! Bounded regular expressions for editor previews. Branches preserve capture positions.
package editor.pattern
import std.string as s
import std.bytes as by

/// @internal
struct Program
  query, pos, groups, steps, sensitive, root, fault, closed, attempts,
end struct

/// @internal
struct Op
  kind, value, next, other,
end struct

/// @internal
function _peek(p)
  if p.pos >= len(p.query) then return "" end if
  return p.query[p.pos]
end function

/// @internal
function _take(p)
  ch = _peek(p)
  if ch == "" then p.fault = "Incomplete pattern."; return "" end if
  p.pos = p.pos+1
  return ch
end function

/// @internal
function _escape(ch)
  if ch == "n" then return "\n" end if
  if ch == "r" then return "\r" end if
  if ch == "t" then return "\t" end if
  return ch
end function

/// @internal
function _unit(p)
  ch = _take(p)
  if ch == "\\" then
    ch = _take(p)
    if s.contains("wsdWSDbB",ch) then return ["escape",ch] end if
    if s.contains("0123456789",ch) then p.fault = "Unexpected numeric escape." end if
    ch = _escape(ch)
  end if
  if not p.sensitive then ch = s.toLowerAscii(ch) end if
  return ["char",ch]
end function

/// @internal
function _atom(p, depth)
  ch = _peek(p)
  if ch == "\\" and p.pos+1 < len(p.query) and s.contains("123456789",p.query[p.pos+1]) then
    p.pos = p.pos+1
    number = toNumber(_take(p))
    if not p.closed[number] then p.fault = "Reference to an unknown or open capture group." end if
    return ["ref",number*2]
  end if
  if ch == "(" then
    p.pos = p.pos+1
    group = 0
    kind = "group"
    if _peek(p) == "?" then
      p.pos = p.pos+1
      mode = _take(p)
      if mode == "<" then
        mode = _take(p)
        kind = "behind"
      else if mode != ":" then
        kind = "ahead"
      end if
      if kind != "group" then
        if mode != "=" and mode != "!" then p.fault = "Unsupported group extension."; return [] end if
        group = mode == "="
      end if
    else
      p.groups = p.groups+1
      group = p.groups
    end if
    inherited = p.groups
    tree = _parse(p,depth+1)
    if _take(p) != ")" then p.fault = "Missing closing parenthesis." end if
    if kind == "group" then
      if group > 0 and group < 10 then p.closed[group] = true end if
      return [kind,group,tree]
    end if
    return ["assert",group,tree,kind == "behind",inherited]
  end if
  if ch == "[" then
    p.pos = p.pos+1
    inverse = _peek(p) == "^"
    if inverse then p.pos = p.pos+1 end if
    items = []
    while p.pos < len(p.query) and _peek(p) != "]"
      item = _unit(p)
      if _peek(p) == "-" and p.pos+1 < len(p.query) and p.query[p.pos+1] != "]" then
        p.pos = p.pos+1
        last = _unit(p)
        if item[0] != "char" or last[0] != "char" or by.compare(bytes(last[1]),bytes(item[1])) < 0 then p.fault = "Invalid character range." end if
        item = ["range",item[1],last[1]]
      end if
      items = items + [item]
    end while
    if _take(p) != "]" or len(items) == 0 then p.fault = "Invalid character class." end if
    return ["class",items,inverse]
  end if
  if s.contains(".^$",ch) then return [_take(p),0] end if
  if s.contains("*?+{}",ch) then p.fault = "Unexpected repetition operator." end if
  return _unit(p)
end function

/// @internal
function _number(p)
  n = 0
  start = p.pos
  while p.pos < len(p.query) and s.contains("0123456789",_peek(p))
    n = n*10 + toNumber(_take(p))
    if n > 256 then p.fault = "Repeat count exceeds 256."; break end if
  end while
  if p.pos == start then return -1 end if
  return n
end function

/// @internal
function _parse(p, depth)
  if depth > 32 then p.fault = "Pattern nested too deeply."; return [] end if
  branches = []
  seq = []
  while p.pos < len(p.query) and _peek(p) != ")" and p.fault == ""
    if _peek(p) == "|" then
      p.pos = p.pos+1
      branches = branches + [seq]
      seq = []
      continue
    end if
    node = _atom(p,depth)
    op = _peek(p)
    low = 1
    high = 1
    lazy = false
    if op != "" and s.contains("*+?{",op) then
      p.pos = p.pos+1
      if op == "*" or op == "?" then low = 0 end if
      if op == "*" or op == "+" then high = -1 end if
      if op == "{" then
        low = _number(p)
        high = low
        if _peek(p) == "," then p.pos = p.pos+1; high = _number(p) end if
        if _take(p) != "}" or low < 0 or (high >= 0 and high < low) then p.fault = "Invalid repeat range." end if
      end if
      if _peek(p) == "?" then p.pos = p.pos+1; lazy = true end if
    end if
    seq = seq + [[node,low,high,lazy]]
  end while
  return branches + [seq]
end function

/// @internal
function _localRefs(branches,inherited)
  for each seq in branches
    for each item in seq
      node = item[0]
      if node[0] == "ref" and node[1] > inherited*2 then return true end if
      if node[0] == "group" or node[0] == "assert" then
        if _localRefs(node[2],inherited) then return true end if
      end if
    end for
  end for
  return false
end function

/// @internal
function _emit(p, node, rest, backward)
  p.steps = p.steps+1
  if p.steps > 2048 then p.fault = "Expanded pattern is too large."; return void end if
  if node[0] == "assert" then
    // Lookbehind normally consumes from right to left. A local backreference
    // needs its capture first, so that assertion uses a forward end constraint.
    retry = node[3] and _localRefs(node[2],node[4])
    reverse = node[3] and not retry
    sub = _compile(p,node[2],Op("end",0,void,void),reverse)
    return Op("assert",[node[1],reverse,retry],rest,sub)
  end if
  if node[0] != "group" then return Op("test",node,rest,void) end if
  index = node[1]*2
  if index == 0 then return _compile(p,node[2],rest,backward) end if
  first = index
  last = index+1
  if backward then first = index+1; last = index end if
  return Op("save",first,_compile(p,node[2],Op("save",last,rest,void),backward),void)
end function

/// @internal
function _compile(p, branches, rest, backward = false)
  result = void
  i = len(branches)
  while i > 0 and p.fault == ""
    i = i-1
    seq = branches[i]
    head = rest
    j = len(seq)
    while j > 0 and p.fault == ""
      j = j-1
      item = seq[j]
      if backward then item = seq[len(seq)-1-j] end if
      n = item[2]
      if n < 0 then
        fork = Op("split",0,void,head)
        repeatBody = _emit(p,item[0],fork,backward)
        if item[3] then fork.next = head; fork.other = repeatBody else fork.next = repeatBody end if
        head = fork
      end if
      while n > item[1] and p.fault == ""
        take = _emit(p,item[0],head,backward)
        if item[3] then head = Op("split",0,head,take) else head = Op("split",0,take,head) end if
        n = n-1
      end while
      n = item[1]
      while n > 0 and p.fault == ""
        head = _emit(p,item[0],head,backward)
        n = n-1
      end while
    end while
    if result is void then result = head else result = Op("split",0,head,result) end if
  end while
  return result
end function

/// Prepare a reusable pattern for a project search.
/// @param query Regular expression.
/// @param sensitive Match letter case exactly.
function prepare(query, sensitive)
  p = Program(query,0,0,0,sensitive,void,"",array(10,false),0)
  if len(query) > 1024 then p.fault = "Pattern exceeds 1024 characters."; return p end if
  tree = _parse(p,0)
  if p.fault == "" and p.pos < len(query) then p.fault = "Unexpected closing parenthesis." end if
  if p.fault == "" then p.root = _compile(p,tree,Op("end",0,void,void)) end if
  return p
end function

/// @internal
function _word(ch)
  return ch != "" and (s.contains("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789",ch) or ch == "_")
end function

/// @internal
function _accept(node,ch)
  kind = node[0]
  value = node[1]
  if kind == "char" then return ch == value end if
  if kind == "." then return ch != "\n" end if
  if kind == "range" then return by.compare(bytes(ch),bytes(value)) >= 0 and by.compare(bytes(ch),bytes(node[2])) <= 0 end if
  if kind == "class" then
    for each test in value
      if _accept(test,ch) then return not node[2] end if
    end for
    return node[2]
  end if
  if value == "w" then return _word(ch) end if
  if value == "W" then return not _word(ch) end if
  if value == "d" then return s.contains("0123456789",ch) end if
  if value == "D" then return not s.contains("0123456789",ch) end if
  if value == "s" then return s.contains(" \r\n\t",ch) end if
  return not s.contains(" \r\n\t",ch)
end function

/// @internal
function _slot(p,chain,index)
  while chain is void == false
    p.attempts = p.attempts+1
    if p.attempts > 5000000 then p.fault = "Pattern too expensive."; return -1 end if
    if chain[0] == index then return chain[1] end if
    chain = chain[2]
  end while
  return -1
end function

/// Find the next match. Assertions share the backtracking budget.
/// @param p Compiled search program.
/// @param text Subject, already folded for insensitive searches.
/// @param start First candidate character.
function find(p,text,start)
  p.attempts = 0
  result = _run(p,text,start,p.root,void,false)
  if result is void then return void end if
  slots = array(2+2*p.groups,-1)
  slots[0] = result[0]
  slots[1] = result[1]
  captures = result[2]
  while captures is void == false
    if slots[captures[0]] < 0 then slots[captures[0]] = captures[1] end if
    captures = captures[2]
  end while
  return slots
end function

/// @internal
function _run(p,text,start,entry,inherited,anchored,backward = false,finish = -1)
  stack = void
  direction = 1
  if backward then direction = -1 end if
  while start <= len(text)
    pc = entry
    at = start
    captures = inherited
    budget = 0
    while true
      p.attempts = p.attempts+1
      budget = budget+1
      if p.attempts > 5000000 or budget > 8192 then p.fault = "Pattern too expensive or empty repetition."; return void end if
      if pc.kind == "end" then
        if finish >= 0 and at != finish then
          if stack is void then break end if
          pc = stack[0]
          at = stack[1]
          captures = stack[2]
          stack = stack[3]
          continue
        end if
        return [start,at,captures]
      else if pc.kind == "split" then
        stack = [pc.other,at,captures,stack]
      else if pc.kind == "save" then
        captures = [pc.value,at,captures]
      else
        ok = false
        test = pc.value
        ch = ""
        if at < len(text) then ch = text[at] end if
        if pc.kind == "assert" then
          probe = void
          if test[2] then
            candidate = at
            while candidate >= 0 and probe is void and p.fault == ""
              probe = _run(p,text,candidate,pc.other,captures,true,false,at)
              candidate = candidate-1
            end while
          else
            probe = _run(p,text,at,pc.other,captures,true,test[1])
          end if
          if p.fault != "" then return void end if
          if probe is void then
            ok = not test[0]
          else
            ok = test[0]
            if ok then captures = probe[2] end if
          end if
        else if test[0] == "ref" then
          left = _slot(p,captures,test[1])
          right = _slot(p,captures,test[1]+1)
          size = right-left
          offset = at
          if backward then offset = at-size end if
          if left >= 0 and size >= 0 and offset >= 0 and offset+size <= len(text) then
            p.attempts = p.attempts+size
            ok = s.substr(text,left,size) == s.substr(text,offset,size)
            if ok and size > 0 then at = at+size*direction; budget = 0 end if
          end if
        else if test[0] == "^" then
          ok = at == 0 or text[at-1] == "\n"
        else if test[0] == "$" then
          ok = ch == "" or ch == "\n"
        else if test[0] == "escape" and (test[1] == "b" or test[1] == "B") then
          boundary = (at > 0 and _word(text[at-1])) != _word(ch)
          ok = boundary == (test[1] == "b")
        else
          if backward then
            ch = ""
            if at > 0 then ch = text[at-1] end if
          end if
          ok = ch != "" and _accept(test,ch)
          if ok then at = at+direction; budget = 0 end if
        end if
        if not ok then
          if stack is void then break end if
          pc = stack[0]
          at = stack[1]
          captures = stack[2]
          stack = stack[3]
          continue
        end if
      end if
      pc = pc.next
    end while
    if anchored then return void end if
    start = start+1
  end while
  return void
end function

/// Expand numbered capture references in a replacement.
/// @param text Original source text.
/// @param slots Character offset pairs for each group.
/// @param replacement User replacement template.
function expand(text,slots,replacement)
  value = ""
  i = 0
  while i < len(replacement)
    ch = replacement[i]
    if ch == "\\" then
      i = i+1
      if i == len(replacement) then return error(7902,"Incomplete replacement escape.") end if
      ch = replacement[i]
      if s.contains("0123456789",ch) then
        index = 2*toNumber(ch)
        if index >= len(slots) then return error(7902,"Unknown capture group.") end if
        ch = ""
        if slots[index] >= 0 then ch = s.substr(text,slots[index],slots[index+1]-slots[index]) end if
      else
        ch = _escape(ch)
      end if
    end if
    value = value + ch
    i = i+1
  end while
  return value
end function
