return {
  "nvim-treesitter/nvim-treesitter",
 -- branch = "master", -- 或 "v0.9.2" 等稳定版本
  event = "VeryLazy",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "lua", "toml" },
      highlight = { enable = true },
    })
  end,
}
