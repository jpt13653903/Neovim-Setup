;; extends

(namespace_definition
  (declaration_list) @indent.begin)

(namespace_definition
  (declaration_list
    "}" @indent.end))

((field_declaration_list
  (access_specifier)) @indent.begin
  (#set! indent.levels 2))

((field_declaration_list
  (access_specifier)
  "}" @indent.branch)
  (#set! indent.levels 2))

; A comment directly above an access specifier (e.g. a //---- separator)
; lines up with the specifier
(field_declaration_list
  (comment) @indent.branch
  .
  (access_specifier))
