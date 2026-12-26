([
  (for_statement)
  (if_statement)
  (while_statement)
  (do_statement)
  (switch_statement)
  (case_statement)
  (struct_specifier)
  (enum_specifier)
  (preproc_if)
  (preproc_elif)
  (preproc_else)
  (preproc_function_def)
  (initializer_list)
  (gnu_asm_expression)
  (preproc_include)+
] @fold
  (#manu-multiline? @fold))

([
  (for_range_loop)
  (class_specifier)
  (field_declaration
    type: (enum_specifier)
    default_value: (initializer_list))
  (template_declaration)
  (try_statement)
  (catch_clause)
] @fold (#manu-multiline? @fold))

((compound_statement (compound_statement) @fold)
  (#manu-multiline? @fold))

([
  (function_definition body: (compound_statement) @fold)
  (lambda_expression body: (compound_statement) @fold)
] (#manu-fold-body! @fold))

; Only function-try-blocks have a signature to fold into the body.
((try_statement
  [
    body: (compound_statement) @fold
    (catch_clause body: (compound_statement) @fold)
  ]) @_try
  (#has-parent? @_try "function_definition")
  (#manu-fold-body! @fold))

; The dialect's `with (...)` can be parsed as a separate incomplete statement.
((_
  [(declaration) (template_declaration (declaration))]
  .
  (expression_statement (call_expression) (MISSING ";")) @_constraint
  .
  (compound_statement) @fold)
  (#lua-match? @_constraint "%f[%w_]with%s*%(")
  (#manu-fold-body! @fold))

((comment) @fold
  (#manu-fold-comment! @fold))

