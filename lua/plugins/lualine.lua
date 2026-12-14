return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("lualine").setup({
      options = {
        theme = "auto",
      },
      sections = {
        lualine_x = {
          {
            function()
              if vim.fn.mode():find("[vV]") then
                return vim.fn.wordcount().visual_words .. " words"
              end
              return vim.fn.wordcount().words .. " words"
            end,
            cond = function()
              return vim.bo.filetype == "markdown"
            end,
          },
          "encoding",
          "fileformat",
          "filetype",
          {
            function()
              return require("pomodoro").statusline()
            end,
          },
        },
        -- Right end, left to right: progress takes the branch block's colors
        -- (section b), location takes the colors progress used to have
        -- (section y), and the clock takes the mode block's colors (section a).
        -- Colors are read from lualine's own per-mode highlight groups, so the
        -- right end follows the mode the same way the left end does.
        lualine_y = {
          {
            "progress",
            color = function()
              local utils = require("lualine.utils.utils")
              local group = "lualine_b" .. require("lualine.highlight").get_mode_suffix()
              return {
                fg = utils.extract_highlight_colors(group, "fg"),
                bg = utils.extract_highlight_colors(group, "bg"),
              }
            end,
          },
          -- lualine only draws the arrow between sections; giving location its
          -- own left separator draws one between it and progress too.
          { "location", separator = { left = "\u{e0b2}" } }, -- powerline left arrow, as the theme uses
        },
        lualine_z = {
          {
            function()
              return os.date("%H:%M:%S")
            end,
          },
        },
      },
    })
  end,
}
