-- Neovim is used for reading code and git commit messages. AstroNvim's
-- built-ins cover the file tree, picker, treesitter and git signs.
---@type LazySpec
return {
  { "AstroNvim/astrocommunity" },
  { import = "astrocommunity.colorscheme.tokyonight-nvim" },
  { import = "astrocommunity.markdown-and-latex.render-markdown-nvim" },
  { import = "astrocommunity.git.codediff-nvim" },
}
