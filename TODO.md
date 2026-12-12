Neovim config modernisation (checked against Neovim 0.13 runtime docs)
======================================================================

Suggested order: sections 1 and 3 first (mostly deleting code / fixing real
problems), then decide on section 2 (it changes how commenting works).


1. Things that duplicate or work against Neovim
-----------------------------------------------

- [x] File types are detected twice
      The Vimscript files in ftdetect/ repeat lua/config/filetypes.lua
      (vim.filetype.add). Only extras in ftdetect/: .ipp, .tcc, .tpp
      (ftdetect/cpp.vim). Move those into filetypes.lua, delete ftdetect/.

- [x] Rounded borders set one by one
      border = 'rounded' appears in K, <C-k>, gl and the floating terminal.
      vim.o.winborder = 'rounded' covers all floating windows.
      The K mappings in ftplugin/cpp.lua and ftplugin/vhdl.lua then mostly go.
      (The MATLAB K mapping does real work and stays.)

- [x] LSP keymaps repeat Neovim's defaults
      Since 0.11 these are mapped automatically: grn (rename), grr (references),
      gri (implementation), gra (code action), K (hover).
      ftplugin/cpp.lua and ftplugin/matlab.lua remap them.
      NOTE: in both, gri goes to *definition*, not implementation; in cpp.lua it
      calls definition() twice (jump past declaration?). Decide if deliberate.

- [x] Same on_attach copied into every LSP server
      lsp/clangd.lua, lsp/matlab_ls.lua, lsp/vhdl_ls.lua all disable semantic
      tokens and enable completion identically. Use one LspAttach autocmd;
      each file shrinks to cmd, filetypes, root_markers (+ matlab's extras).

- [x] Drop the undotree plugin
      0.13 ships it: :packadd nvim.undotree, then :Undotree.
      Replaces mbbill/undotree and the undotree_DiffCommand = "FC" workaround.

- [ ] Settings that are defaults or fixed (lua/config/set.lua)
      encoding = 'utf-8' (always UTF-8 in Neovim, can't change),
      hlsearch, incsearch, autoindent (on by default).
      tabstop = 4 in most ftplugins repeats the global setting.


2. Commenting
-------------

- [ ] Replace CommentKeymap (lua/common/GenericKeymaps.lua + ~15 ftplugins)
      Neovim 0.10+ has built-in gc{motion}, gcc and visual gc, using
      'commentstring' (treesitter-aware for embedded languages). Options:
        a) switch to gc (toggles), or
        b) keep <leader>c (add) / <leader>C (remove) but define them once,
           globally, from 'commentstring'.
      Either way most ftplugins become empty or one line.


3. Hygiene and real bugs
------------------------

- [ ] Variables leak into the global namespace
      CommentKeymap, MyFoldText, onResize, lualine, my_tabline.
      plugin/telescope.lua: filename and find_command (missing 'local').

- [ ] Autocommands written as strings
      vim.cmd.autocmd('...') in lua/config/autocmd.lua and plugin/lualine.lua.
      Use nvim_create_autocmd with an augroup so re-sourcing doesn't duplicate.

- [ ] Trailing-whitespace removal on save has side effects
      BufWrite '%s/\s\+$//' moves the cursor and overwrites the last search.
      Use BufWritePre with keeppatterns and save/restore the view.

- [ ] vim.tbl_flatten is deprecated (plugin/telescope.lua)
      Neither call needs it: in live_multigrep just append to the table; in
      goto_file it does nothing.


4. Minor
--------

- [ ] plugin/floaterminal.lua: vim.fn.has('win32') == 1 instead of
      vim.uv.os_uname().sysname == 'Windows_NT'.

- [ ] oil.nvim is installed but nothing maps to it. Drop it, or keep it for
      file operations dir.lua doesn't have (e.g. rename).

- [ ] Commented-out treesitter folding/indent in set.lua:
      vim.treesitter.foldexpr() is mature now if you want to retry (optional).
