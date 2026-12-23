// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! MiniGui 0.4 MSON toolbox and code-behind event vocabulary.
package designer.catalog

/// @internal
function contains(items, value)
  for each item in items
    if item == value then return true end if
  end for
  return false
end function

/// @internal
function pages()
  return ["Common", "Input", "Data", "Navigation", "Visual", "Layout"]
end function

/// @internal
function types()
  return [
    "Button", "Label", "TextBox", "CheckBox", "RadioButton", "ComboBox", "ListBox", "ProgressBar", "PasswordBox",
    "SearchBox", "TextArea", "NumberBox", "SpinBox", "ToggleSwitch", "EditableComboBox", "Slider", "ScrollBar", "LinkLabel",
    "TreeView", "ListView", "Table", "DataGrid", "PropertyGrid", "DatePicker", "DateTimePicker", "TimePicker", "Calendar",
    "MenuBar", "ContextMenu", "ToolBar", "StatusBar", "TrayIcon", "FilePicker", "FolderPicker", "ColorPicker", "TabControl",
    "Image", "DrawingCanvas", "Chart", "WebView", "RichTextBox", "CodeEditor", "Separator", "Splitter", "ScrollViewer",
    "Panel", "GroupBox", "Canvas", "VerticalStack", "HorizontalStack", "Grid", "DockPanel", "WrapPanel"
  ]
end function

/// @internal
function layouts()
  return ["Canvas", "VerticalStack", "HorizontalStack", "Grid", "DockPanel", "WrapPanel"]
end function

/// @internal
function layout(kind)
  return contains(layouts(), kind)
end function

/// @internal
function container(kind)
  return layout(kind) or contains(["Panel", "GroupBox", "TabControl", "ScrollViewer"], kind)
end function

/// @internal
function checks(kind)
  return contains(["CheckBox", "RadioButton", "ToggleSwitch"], kind)
end function

/// @internal
function choices(kind)
  return contains(["ComboBox", "EditableComboBox", "ListBox", "TabControl", "ToolBar", "MenuBar", "ContextMenu", "TrayIcon"], kind)
end function

/// @internal
function number(kind)
  return contains(["Slider", "ScrollBar", "ProgressBar", "NumberBox", "SpinBox"], kind)
end function

/// @internal
function events(kind)
  if layout(kind) then return [] end if
  if kind == "Window" then return ["load", "close", "resized"] end if
  if kind == "TrayIcon" then return ["click", "clicked"] end if
  if kind == "RichTextBox" or kind == "CodeEditor" then return ["textChanged", "changed", "change", "focus", "blur"] end if
  if kind == "PropertyGrid" then return ["selectionChanged", "valueChanged", "changed", "change"] end if
  common = ["focus", "blur"]
  if contains(["Button", "CheckBox", "RadioButton", "ToggleSwitch", "ToolBar", "MenuBar", "ContextMenu", "LinkLabel", "Image", "FilePicker", "FolderPicker", "ColorPicker"], kind) then return ["click", "clicked"] + common end if
  if contains(["TextBox", "SearchBox", "TextArea", "PasswordBox", "DatePicker", "DateTimePicker", "TimePicker", "Calendar"], kind) then return ["textChanged", "changed", "change", "submit", "validating", "validated"] + common end if
  if kind == "NumberBox" or kind == "SpinBox" then return ["textChanged", "valueChanged", "changed", "change", "submit", "validating", "validated"] + common end if
  if contains(["ComboBox", "EditableComboBox", "ListBox", "TabControl", "TreeView", "ListView", "Table", "DataGrid"], kind) then return ["selectionChanged", "selected", "valueChanged", "changed", "change"] + common end if
  if contains(["ScrollBar", "Slider", "ProgressBar", "ScrollViewer"], kind) then return ["scrollChanged", "valueChanged", "changed", "change"] + common end if
  if kind == "Splitter" then return ["valueChanged", "changed", "change"] + common end if
  return common
end function

/// @internal
function key(kind)
  if choices(kind) then return "items" end if
  if checks(kind) then return "checked" end if
  if number(kind) or kind == "ColorPicker" then return "value" end if
  if layout(kind) then
    if kind == "Grid" then return "columns" end if
    return "spacing"
  end if
  if kind == "Image" then return "source" end if
  if kind == "WebView" or kind == "LinkLabel" then return "url" end if
  if kind == "Chart" then return "values" end if
  if kind == "Separator" or kind == "Splitter" then return "orientation" end if
  return "tooltip"
end function

/// @internal
function height(kind)
  if contains(["Chart", "DrawingCanvas", "WebView", "RichTextBox", "CodeEditor", "PropertyGrid"], kind) then return 180 end if
  if contains(["Calendar", "TabControl", "ScrollViewer"], kind) then return 160 end if
  if contains(["Panel", "ListView", "Table", "TreeView", "DataGrid"], kind) then return 120 end if
  if kind == "Image" or kind == "ListBox" then return 96 end if
  if kind == "TextArea" or kind == "GroupBox" then return 80 end if
  if kind == "Separator" or kind == "Splitter" then return 8 end if
  if kind == "Slider" then return 32 end if
  if contains(["Button", "ColorPicker", "FolderPicker", "FilePicker", "ComboBox", "EditableComboBox", "ToolBar"], kind) then return 30 end if
  if checks(kind) then return 22 end if
  if contains(["TextBox", "SearchBox", "PasswordBox", "NumberBox", "SpinBox", "TimePicker", "DatePicker", "DateTimePicker"], kind) then return 26 end if
  return 24
end function

/// @internal
function defaults(node, n)
  kind = node.get("type")
  p = node.get("properties")
  if container(kind) then node.set("children", []) end if
  if layout(kind) then
    p.set("spacing", 6)
    if kind == "Grid" then p.set("columns", 2) end if
    return
  end if
  if checks(kind) or contains(["Button", "Label", "LinkLabel", "GroupBox", "FilePicker", "FolderPicker", "ColorPicker", "StatusBar"], kind) then p.set("text", kind + " " + n) end if
  if number(kind) then p.set("value", 60) end if
  if kind == "ScrollBar" then p.set("orientation", "horizontal") end if
  if kind == "ColorPicker" then p.set("value", "#336699") end if
  if kind == "Chart" then p.set("values", [24, 72, 48, 96]) end if
  if choices(kind) or kind == "TreeView" then
    p.set("items", ["First", "Second", "Third"])
    if contains(["ListBox", "ComboBox", "EditableComboBox", "TabControl"], kind) then p.set("selectedIndex", 0) end if
  end if
  if contains(["Table", "ListView", "DataGrid", "PropertyGrid"], kind) then
    if kind != "PropertyGrid" then p.set("columns", ["Name", "Value"]) end if
    p.set("items", [["First", "1"], ["Second", "2"]])
  end if
end function
