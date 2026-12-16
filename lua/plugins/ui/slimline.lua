return {
  "sschleemilch/slimline.nvim",
  opts = {
    style = "fg",
    spaces = {
      components = "",
      left = "",
      right = "",
    },
    configs = {
      mode = {
        format = {
          ["n"] = { short = "NOR" },
          ["v"] = { short = "VIS" },
          ["V"] = { short = "V-L" },
          ["\22"] = { short = "V-B" },
          ["s"] = { short = "SEL" },
          ["S"] = { short = "S-L" },
          ["\19"] = { short = "S-B" },
          ["i"] = { short = "INS" },
          ["R"] = { short = "REP" },
          ["c"] = { short = "CMD" },
          ["r"] = { short = "PRO" },
          ["!"] = { short = "SHE" },
          ["t"] = { short = "TER" },
          ["U"] = { short = "UNK" },
        },
      },
      filetype_lsp = {
        map_lsps = {
          ["lua_ls"] = "",
          ["gopls"] = "",
          ["powershell_es"] = "",
          ["copilot"] = "",
          ["jsonls"] = "",
          ["yamlls"] = "",
          ["taplo"] = "",
          ["lemminx"] = "󰗀",
        },
      },
    },
    components = {
      right = {
        "diagnostics",
        "filetype_lsp",
        function()
          local pos = vim.api.nvim_win_get_cursor(0)
          local total = vim.api.nvim_buf_line_count(0)
          return string.format("Pos:%d:%d / %d", pos[1], vim.fn.virtcol("."), total)
        end,
        function()
          local weekdays = {
            " [ Sun",
            " [ Mon",
            " [ Tue",
            " [ Wed",
            " [ Thu",
            " [ Fri",
            " [ Sat",
          }
          return string.format("%s | %s", weekdays[tonumber(os.date("%w")) + 1], os.date("%d/%m/%y | %H:%M ]"))
        end,
      },
    },
  },
}
