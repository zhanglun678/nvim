vim.api.nvim_create_autocmd("bufWritePre",{
    pattern = {"*.lua","*.js","*.py"},
    callback = function ()
        vim.cmd("silent! Format") -- 保存自动格式化
        
    end
})
