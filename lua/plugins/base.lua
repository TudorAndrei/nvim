return {
  { "Mofiqul/dracula.nvim" },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "dracula" },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
        "dockerfile",
        "gleam",
        "hjson",
        "just",
        "latex",
        "rust",
        "scss",
        "svelte",
        "typst",
        "vue",
      },
    },
  },
}
