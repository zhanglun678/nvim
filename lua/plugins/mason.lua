-- lsp服务器
return {
    "mason-org/mason.nvim",
    event = "VeryLazy",
    dependencies = {
        "neovim/nvim-lspconfig",
        "mason-org/mason-lspconfig.nvim"
    },
    opts = {},
    config = function(_, opts)
        -- 初始化 Mason
        require("mason").setup(opts)

        local registry = require("mason-registry")
        -- 自动安装 lua-language-server
        local ok, pkg = pcall(registry.get_package, "lua-language-server")
        if ok and not pkg:is_installed() then
            pkg:install()
        end
        local nvim_lsp = require("mason-lspconfig.mappings.server").package_to_lspconfig["lua-language-server"]
       require("mason-lspconfig")[nvim_lsp].setup()

    end
}
