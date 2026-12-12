vim.pack.add({
    { src = 'https://github.com/catppuccin/nvim' },

    { src = "https://github.com/romus204/tree-sitter-manager.nvim" },

    { src = 'https://github.com/nvim-lua/plenary.nvim' },
    { src = 'https://github.com/nvim-telescope/telescope.nvim', version = 'master' },

    -- { src = 'https://github.com/nvim-tree/nvim-web-devicons', opt = true },
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },

    { src = 'https://github.com/ouuan/nvim-bigfile' },

    { src = 'https://github.com/stevearc/oil.nvim' },

    { src = 'https://github.com/williamboman/mason.nvim' },

    { src = 'https://github.com/JuliaEditorSupport/julia-vim' },
})

vim.cmd.packadd('nvim.undotree')


