return {
    "mason-org/mason.nvim",
    event = "VeryLazy",
    dependencies = {
        "neovim/nvim-lspconfig", -- 依然保留作为依赖，虽然不用它的 setup
        "mason-org/mason-lspconfig.nvim"
    },
    config = function(_, opts)
        require("mason").setup(opts)
        local registry = require("mason-registry")
        local success,package = pcall(registry.get_package,"lua-language-server")
        if success and not package:is_installed() then
            package:install()
        end

        local nvim_lsp = require("mason-lspconfig").get_mappings().package_to_lspconfig["lua-language-server"]
--        require("lspconfig")[nvim_lsp].setup({})
        --vim.lsp.config("lua_ls",{})
        vim.lsp.config(nvim_lsp,{})
        vim.cmd("LspStart")
        vim.diagnostic.config({ update_in_insert = true })

    end
    
}
