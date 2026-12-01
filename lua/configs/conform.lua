local options = {
  formatters_by_ft = {
        typst = { "typstyle"},
        lua = { "lua_ls", lsp_format="fallback" },
        tex = { "tex-fmt" },
  },
}

return options
