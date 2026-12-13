;; extends

(preproc_if
  "#endif" @indent.branch @indent.end) @indent.begin

(preproc_ifdef
  "#ifdef"
  "#endif" @indent.branch @indent.end) @indent.begin

; Not a header guard because #define has a different name
((preproc_ifdef
  "#ifndef"
  name: (identifier) @_name
  .
  (preproc_def
    name: (identifier) @_define)
  "#endif" @indent.branch @indent.end) @indent.begin
  (#not-eq? @_name @_define))

; Not a header guard because there's no #define
((preproc_ifdef
  "#ifndef"
  name: (identifier)
  .
  (_) @_first
  "#endif" @indent.branch @indent.end) @indent.begin
  (#not-kind-eq? @_first "preproc_def"))

; Not a header guard because the #define has a value
(preproc_ifdef
  "#ifndef"
  name: (identifier)
  .
  (preproc_def
    value: (_))
  "#endif" @indent.branch @indent.end) @indent.begin

[
  (preproc_else)
  (preproc_elif)
  (preproc_elifdef)
] @indent.branch

; The base query locks these to column 0; indent them with the surrounding code
; instead (indent.disable is handled by the local nvim-treesitter/indent.lua)
([
  "#define"
  "#ifdef"
  "#ifndef"
  "#elif"
  "#if"
  "#else"
  "#endif"
] @indent.zero
  (#set! indent.disable 1))
