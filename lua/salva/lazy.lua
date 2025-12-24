-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- 2. TERMUX PATH INJECTION (The Fix)
-- We manually add Treesitter to the Lua path BEFORE setup runs.
local ts_path = vim.fn.stdpath("data") .. "/lazy/nvim-treesitter"
if vim.uv.fs_stat(ts_path) then
    vim.opt.rtp:prepend(ts_path)
    -- This adds the 'lua' subfolder to the package.path
    package.path = package.path .. ";" .. ts_path .. "/lua/?.lua"
    package.path = package.path .. ";" .. ts_path .. "/lua/?/init.lua"
end

-- Setup lazy.nvim
require("lazy").setup({
    spec = {
        {import = "salva.plugins"},
    },
    -- Configure any other settings here. See the documentation for more details.
    -- automatically check for plugin updates
    checker = { enabled = false },
})
