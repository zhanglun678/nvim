return {
    -- 可以把https://githbu.com省略
    "https://github.com/folke/tokyonight.nvim",
    opts = {
     --   style = "day"
    },
    -- 第一个参数_ 基本用不上，
    config = function (_, opts)
        require("tokyonight").setup(opts)
        -- 自动加载主题
        vim.cmd("colorscheme tokyonight")
    end
}
