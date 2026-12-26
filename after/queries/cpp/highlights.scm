; Include both pairs of brackets in [[attributes]].
(attribute_declaration) @attribute

; Qualifiers

((field_identifier) @qualifier
  (#any-of? @qualifier
   "proposition"
  )
  (#set! "priority" 125))

((type_identifier) @qualifier
  (#any-of? @qualifier
    "cast"
    "proposition" 
  )
  (#set! "priority" 125))

((identifier) @qualifier
  (#any-of? @qualifier
    "cast"
    "proposition" 
  )
  (#set! "priority" 125))

; Keywords

((field_identifier) @keyword
  (#any-of? @keyword
   "cons"
   "glob"
   "noexce"
  )
  (#set! "priority" 125))


((identifier) @keyword
  (#any-of? @keyword
    "cons"
    "comp"
    "declt"
    "fn"
    "glob"
    "noexce"
    "odef"
    "proc"
    "sloc"
    "tloc"
    "with"
  )
  (#set! "priority" 125))

((type_identifier) @keyword
  (#any-of? @keyword
    "cons"
    "comp"
    "declt"
    "fn"
    "proc"
    "glob"
    "odef"
    "with"
  )
  (#set! "priority" 125))

((type_qualifier) @keyword
  (#any-of? @keyword
    "odef"
  )
  (#set! "priority" 125))

; Constants

((identifier) @constant.special
  (#any-of? @constant.special
    "null"
    "none"
  )
  (#set! "priority" 125))
