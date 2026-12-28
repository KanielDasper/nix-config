{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    plugins = with pkgs.vimPlugins; [
      nvim-lspconfig
      vim-fugitive
    ];
    extraPackages = with pkgs; [
      jdt-language-server
      lua-language-server
      nixd
      nixfmt
      ripgrep
      ruff
      tombi
      ty
      vscode-json-languageserver
    ];
    initLua = ''
    vim.opt.number = true
    vim.opt.undofile = true
    vim.opt.cursorline = true
    vim.opt.smartcase = true
    vim.opt.ignorecase = true
    vim.opt.expandtab = true
    vim.opt.shiftwidth = 2
    vim.opt.signcolumn = "yes"
    vim.opt.clipboard = "unnamedplus"
    vim.opt.completeopt = { "menuone", "fuzzy", "noselect", "popup" }
    vim.cmd.colorscheme("retrobox")
    vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
    vim.keymap.set("ca", "grep", "silent! grep!")
    vim.keymap.set("n", "-", "<CMD>Explore<CR>")
    vim.keymap.set("n", "gd", vim.lsp.buf.definition)
    vim.keymap.set("n", "yp", function()
      local root = vim.fs.root(0, ".git")
      if not root then
        return
      end
      local pointer = vim.fs.relpath(root, vim.fn.expand("%:p")) .. ":" .. vim.fn.line(".")
      vim.fn.setreg("+", pointer)
    end)

    vim.opt.findfunc = function(arg)
      local files = vim.fn.systemlist({ "git", "ls-files", "--cached", "--others", "--exclude-standard" })
      if vim.v.shell_error ~= 0 then
        files = vim.fn.systemlist({ "rg", "--files", "--hidden", "--glob", "!.git" })
      end
      return (arg == "" and files) or vim.fn.matchfuzzy(files, arg)
    end
    vim.cmd.autocmd("QuickFixCmdPost grep copen")
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method("textDocument/completion") then
          client.server_capabilities.completionProvider.triggerCharacters = vim.tbl_map(string.char, vim.fn.range(32, 126))
          vim.lsp.completion.enable(true, client.id, ev.buf, {
            autotrigger = true,
            convert = function()
              return { menu = "" }
            end,
          })
        end
      end,
    })
    vim.lsp.enable({
      "jdtls",
      "jsonls",
      "nixd",
      "nixfmt",
      "ruff",
      "lua_ls",
      "tombi",
      "tsc",
      "ty",
    })
    '';
  };
}
