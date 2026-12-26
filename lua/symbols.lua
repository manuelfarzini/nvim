local symbols = {
  ["?alpha"] = "α",
  ["?beta"] = "β",
  ["?gamma"] = "γ",
  ["?delta"] = "δ",
  ["?epsilon"] = "ε",
  ["?zeta"] = "ζ",
  ["?eta"] = "η",
  ["?theta"] = "θ",
  ["?iota"] = "ι",
  ["?kappa"] = "κ",
  ["?lambda"] = "λ",
  ["?mu"] = "μ",
  ["?nu"] = "ν",
  ["?xi"] = "ξ",
  ["?omic"] = "ο",
  ["?pi"] = "π",
  ["?rho"] = "ρ",
  ["?sigma"] = "σ",
  ["?tau"] = "τ",
  ["?upsi"] = "υ",
  ["?phi"] = "φ",
  ["?chi"] = "χ",
  ["?psi"] = "ψ",
  ["?omega"] = "ω",
  ["?Gamma"] = "Γ",
  ["?Delta"] = "Δ",
  ["?Theta"] = "Θ",
  ["?Lambda"] = "Λ",
  ["?Xi"] = "Ξ",
  ["?Omic"] = "Ο",
  ["?Pi"] = "Π",
  ["?Phi"] = "Φ",
  ["?Psi"] = "Ψ",
  ["?Omega"] = "Ω",
  ["?sum"] = "Σ",
  ["?int"] = "∫",

  ["?minus"] = "−",
  ["?times"] = "×",
  ["?divide"] = "÷",
  ["?cdot"] = "⋅",

  ["?sub"] = "⊂",
  ["?subeq"] = "⊆",
  ["?in"] = "∈",
  ["?notin"] = "∉",
  ["?cup"] = "∪",
  ["?cap"] = "∩",
  ["?setmin"] = "∖",
  ["?empty"] = "∅",

  ["?bot"] = "⟂",
  ["?not"] = "¬",
  ["?or"] = "∨",
  ["?and"] = "∧",
  ["?forall"] = "∀",
  ["?exist"] = "∃",
  ["?nexist"] = "∄",

  ["?right"] = "→",
  ["?left"] = "←",
  ["?impl"] = "⇒",
  ["?iff"] = "⇔",

  ["?infty"] = "∞",
  ["?def"] = "≔",
  ["?equi"] = "≡",
  ["?approx"] = "≈",
  ["?neq"] = "≠",
  ["?leq"] = "≤",
  ["?geq"] = "≥",

  ["?dots"] = "…",
}

local enabled = false

function _G.symbols_on()
  if enabled then return end
  for key, symbol in pairs(symbols) do
    vim.keymap.set("i", key, function() vim.api.nvim_put(symbol, "c", true, true) end, { silent = true })
  end
  enabled = true
end

function _G.symbols_off()
  if not enabled then return end
  for key in pairs(symbols) do
    vim.keymap.del("i", key)
  end
  enabled = false
end

vim.api.nvim_create_user_command("SymbolsOn", symbols_on, {})
vim.api.nvim_create_user_command("SymbolsOff", symbols_off, {})
