return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false, -- Tell lazy.nvim not to try and manage this
    config = function()
        -- At this point, nvim-treesitter MUST be found because it's in /start/
        local status, configs = pcall(require, "nvim-treesitter.configs")
        if not status then
            return -- No error, just skip if it fails
        end

        require('nvim-treesitter.install').compilers = { "clang" }

        configs.setup({
            ensure_installed = { "c", "lua", "rust", "cpp", "javascript" },
            highlight = { enable = true },
            indent = { enable = true },
        })
    end
}
