return {
    -- buffer 管理插件
    "akinsho/bufferline.nvim",
    dependencies = {

        "nvim-tree/nvim-web-devicons"
    },
    opts = {
        options ={
            diagnostics = "nvim_lsp",
            diagnostics_indicator = function (_,_,dict,_)
                local indicator = " "
                for level , num in pairs(dict) do
                    local symbol
                    if level == "erro" then
                        symbol = " "
                    elseif level == "warning" then
                        symbol = " "
                    else
                        symbol = " "
                    end
                    indicator = indicator .. num .. symbol
                end
                return indicator
            end
        }
    },
    keys = {
        -- 上一个buffer
        {"<leader>bh",":BufferLineCyclePrev<CR>",silent = true},
        -- 下一个buffer
        {"<leader>bl",":BufferLineCycleNext<CR>",silent = true},
        -- 删除一个buffer
        {"<leader>bd",":bdelete<CR>",silent = true},
    },
    -- 是否懒加载
    lazy = false,
}
