return {
    "mason-org/mason.nvim",
    event = "VeryLazy", -- Mason 可以懒加载
    dependencies = {
        "neovim/nvim-lspconfig",
        "mason-org/mason-lspconfig.nvim",
    },
    config = function(_, opts)
        require("mason").setup(opts)

        -- 核心修复：不要在 mason 的 setup 里直接调用 LspStart
        -- vim.cmd("LspStart")  <-- 删除这行

        -- 建议将诊断配置移到这里，或者移到单独的 lsp.lua 文件中
        vim.diagnostic.config({
            virtual_text = true,
            update_in_insert = true,
        })

        local registry = require("mason-registry")

        -- 辅助函数：安装未安装的包
        local function ensure_installed(name)
            local success, package = pcall(registry.get_package, name)
            if success and not package:is_installed() then
                package:install()
            end
        end

        -- 定义服务器列表
        local servers = {
            ["lua-language-server"] = {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                    },
                },
            },
            ["pyright"] = {},
            ["html-lsp"] = {},
            ["css-lsp"] = {},
            ["typescript-language-server"] = {},
            ["emmet-ls"] = {},
        }

        -- 遍历并确保安装
        for server_name, _ in pairs(servers) do
            ensure_installed(server_name)
        end

        -- 【关键】使用 mason-lspconfig 来统一处理 setup
        -- 这样就不需要自己写复杂的循环去调用 lspconfig.setup 了
        require("mason-lspconfig").setup({
            ensure_installed = vim.tbl_keys(servers),
            automatic_installation = true,
            handlers = {
                -- 默认 handler：处理所有未单独配置的服务器
                function(server_name)
                    local capabilities = require("blink.cmp").get_lsp_capabilities()

                    -- 获取我们在上面定义的特定配置
                    local specific_config = servers[server_name] or {}

                    -- 合并配置
                    local final_config = vim.tbl_deep_extend("force", {
                        capabilities = capabilities,
                        on_attach = function(client, bufnr)
                            -- 禁用格式化，通常交给 formatter 插件
                            client.server_capabilities.documentFormattingProvider = false
                            client.server_capabilities.documentRangeFormattingProvider = false
                        end,
                    }, specific_config)

                    -- 使用标准的 lspconfig setup
                    require("lspconfig")[server_name].setup(final_config)
                end,
            },
        })
    end,
}
