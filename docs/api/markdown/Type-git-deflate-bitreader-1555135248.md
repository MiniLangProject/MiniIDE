# `git.deflate.BitReader`

[Home](README.md) · [Source file](File-src-git-deflate-ml-1200560269.md)

<a id="struct-struct-git-deflate-bitreader-struct-bitreader-src-git-deflate-ml-1966220002"></a>
## BitReader

```ml
struct BitReader
```

Mutable least-significant-bit-first Deflate reader.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L19)

## Members

<a id="field-field-git-deflate-bitreader-bitcount-bitcount-src-git-deflate-ml-1123142548"></a>
### bitCount

```ml
bitCount
```

Number of buffered bits.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L27)

<a id="field-field-git-deflate-bitreader-bits-bits-src-git-deflate-ml-1546889584"></a>
### bits

```ml
bits
```

Buffered low-order bits.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L25)

<a id="field-field-git-deflate-bitreader-data-data-src-git-deflate-ml-1827005808"></a>
### data

```ml
data
```

Compressed input bytes.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L21)

<a id="field-field-git-deflate-bitreader-failed-failed-src-git-deflate-ml-1193768062"></a>
### failed

```ml
failed
```

Whether an invalid read occurred.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L29)

<a id="field-field-git-deflate-bitreader-position-position-src-git-deflate-ml-1904143018"></a>
### position

```ml
position
```

Next unread byte offset.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L23)
