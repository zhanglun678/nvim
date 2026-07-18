
return {
  -- 标记这是本地自定义插件，不远程下载
  dir = vim.fn.stdpath("config") .. "/lua",
  name = "whid-local",
  -- Lazy加载完成后执行注册命令、高亮（替代原来的 plugin/whid.vim）
  config = function()
    -- 注册 :Whid 命令
    vim.api.nvim_create_user_command("Whid", function()
      -- 加载上面 lua/whid.lua 里导出的 whid 函数
      require("whid").whid()
    end, { desc = "查看Git历史修改文件列表" })

    -- 定义弹窗高亮组，等价 hi def link
    vim.api.nvim_set_hl(0, "WhidHeader", { link = "Number" })
    vim.api.nvim_set_hl(0, "WhidSubHeader", { link = "Identifier" })
  end
}
