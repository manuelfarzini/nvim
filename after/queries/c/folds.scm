; extends

((function_definition body: (compound_statement) @fold)
  (#manu-fold-body! @fold))

((comment) @fold
  (#manu-fold-comment! @fold))
