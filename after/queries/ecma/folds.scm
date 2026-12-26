; extends

([
  (function_declaration body: (statement_block) @fold)
  (function_expression body: (statement_block) @fold)
  (generator_function body: (statement_block) @fold)
  (generator_function_declaration body: (statement_block) @fold)
  (method_definition body: (statement_block) @fold)
  (arrow_function body: (statement_block) @fold)
]
  (#manu-fold-body! @fold))

((comment) @fold
  (#manu-fold-comment! @fold))
