; extends

([
  (method_declaration body: (block) @fold)
  (constructor_declaration body: (constructor_body) @fold)
  (compact_constructor_declaration body: (block) @fold)
  (lambda_expression body: (block) @fold)
]
  (#manu-fold-body! @fold))

(block_comment) @fold

((line_comment) @fold
  (#manu-fold-comment! @fold))
