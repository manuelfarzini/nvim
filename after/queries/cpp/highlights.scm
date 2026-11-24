;; extends

; Include paths

(preproc_include
  path: (system_lib_string) @include.path)

(preproc_include
  path: (string_literal) @include.path)

; Enhance priority over semantic tokens

((storage_class_specifier) @keyword
  (#set! priority 128))

((auto) @type
  (#set! "priority" 128))

; Qualifiers

((field_identifier) @qualifier
  (#any-of? @qualifier
   "proposition"
  )
  (#set! "priority" 128))

((type_identifier) @qualifier
  (#any-of? @qualifier
    "cast"
    "implicit"
    "proposition" 
    "PlainT"
  )
  (#set! "priority" 128))

((identifier) @qualifier
  (#any-of? @qualifier
    "cast"
    "proposition" 
    "Some"
  )
  (#set! "priority" 128))

; Keywords

((field_identifier) @keyword
  (#any-of? @keyword
   "cons"
   "glob"
   "noexce"
  )
  (#set! "priority" 128))


((identifier) @keyword
  (#any-of? @keyword
    "clos"
    "cons"
    "comp"
    "declt"
    "fn"
    "glob"
    "priv"
    "noexce"
    "onedef"
    "proc"
    "req"
    "with"
  )
  (#set! "priority" 128))

((type_identifier) @keyword
  (#any-of? @keyword
    "cons"
    "comp"
    "declt"
    "fn"
    "proc"
    "glob"
    "priv"
    "onedef"
    "persist"
    "with"
    "Requires"
  )
  (#set! "priority" 128))

((type_qualifier) @keyword
  (#any-of? @keyword
    "priv"
    "onedef"
  )
  (#set! "priority" 128))

; Constants

((identifier) @constant.special
  (#any-of? @constant.special
    "null"
    "nil"
    "none"
  )
  (#set! "priority" 128))
