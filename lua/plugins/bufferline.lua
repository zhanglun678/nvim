return {
    -- buffer 管理插件
    "akinsho/bufferline.nvim",
    dependencies = {

        "nvim-tree/nvim-web-devicons"
    },
    opts = {},
    keys = {
        -- 上一个buffer
        {"<leader>bh",":BufferLineCyclePrev<CR>",silent = true},
        -- 下一个buffer
        {"<leader>bl",":BufferLineCycleNext<CR>",silent = true},
        {"<leader>bp",":BufferLinePick<CR>",silent = true},
        -- 删除一个buffer
        {"<leader>bd",":bdelete<CR>",silent = true},
    },
    -- 是否懒加载
    lazy = false,
}
