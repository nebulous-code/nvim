return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({})

      -- Keymaps
      -- Dotfiles and gitignored files (scratch docs, one-off scripts, CSVs kept
      -- out of git) are included; only .git and dependency folders are skipped.
      vim.keymap.set("n", "<leader>ff", function()
        builtin.find_files({
          find_command = {
            "fd", "--type", "f", "--hidden", "--no-ignore",
            "--exclude", ".git", "--exclude", "node_modules", "--exclude", "target",
          },
        })
      end, { desc = "Find files" })
      -- Everything under home, dotfiles and gitignored files included: repos
      -- under home ignore things you still want to open (~/docker ignores
      -- *.md, for one). The excludes skip the big caches and installed-package
      -- folders that would otherwise flood the list.
      vim.keymap.set("n", "<leader>fF", function()
        builtin.find_files({
          cwd = vim.fn.expand("~"),
          find_command = {
            "fd", "--type", "f", "--hidden", "--no-ignore",
            "--exclude", ".git", "--exclude", "node_modules", "--exclude", "target",
            "--exclude", ".cache", "--exclude", ".local/share", "--exclude", ".npm",
            "--exclude", ".nvm", "--exclude", ".cargo", "--exclude", ".rustup",
            "--exclude", "go/pkg", "--exclude", ".mozilla",
            -- flatpak app data (mostly Steam) and Minecraft game files
            "--exclude", ".var", "--exclude", ".minecraft",
          },
        })
      end, { desc = "Find files in home" })
      vim.keymap.set("n", "<leader>fd", builtin.live_grep, { desc = "Search in file details" })
      vim.keymap.set("n", "<leader>fb", function()
        builtin.buffers({ initial_mode = "normal" })
      end, { desc = "Search buffers" })
      vim.keymap.set("n", "<leader>bf", function()
        builtin.buffers({ initial_mode = "normal" })
      end, { desc = "Search buffers" })
       vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
      vim.keymap.set("n", "<leader>fgs", function()
        builtin.git_status({ initial_mode = "normal" })
      end,{ desc = "Git status" })
      vim.keymap.set("n", "<leader>fgb", function()
        builtin.git_branches({ initial_mode = "normal" })
      end,{ desc = "Git branches" })
      vim.keymap.set("n", "<leader>fgc", function()
        builtin.git_commits({ initial_mode = "normal" })
      end,{ desc = "Git commits" })
      end,
  },
}
