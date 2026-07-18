local map = vim.keymap.set
-- leader
--
vim.g.mapleader = " "

-- 刷新配置
map("n","<leader>s",":source<CR>",{desc = "刷新配置"})
map("n","<leader>q","<cmd>q<CR>",{desc = "退出"})
map("n","<leader>v","<cmd>vsplit<CR>",{desc = "左右分屏"})


--vim.keymap.set("n","<leader>f",":lua vim.lsp.buf.format()<CR>",{})
