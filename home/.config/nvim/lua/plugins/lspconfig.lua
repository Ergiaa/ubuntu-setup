return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      -- copilot = {
      --   -- stylua: ignore
      --   keys = {
      --     {
      --       "<M-]>",
      --       function() vim.lsp.inline_completion.select({ count = 1 }) end,
      --       desc = "Next Copilot Suggestion",
      --       mode = { "i", "n" },
      --     },
      --     {
      --       "<M-[>",
      --       function() vim.lsp.inline_completion.select({ count = -1 }) end,
      --       desc = "Prev Copilot Suggestion",
      --       mode = { "i", "n" },
      --     },
      --     {
      --       "<C-l>",
      --       vim.lsp.inline_completion.get,
      --       desc = "Accept Copilot Suggestion",
      --       mode = { "i" }
      --     }
      --   },
      -- },
    },
  },
}
