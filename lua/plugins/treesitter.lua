return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  main = "nvim-treesitter",
  opts = {
    ensure_installed = { "lua", "c", "markdown", "kotlin", "svelte", "css", "html", "zig", "http" },
    auto_install = true,
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
    },
  },
}
