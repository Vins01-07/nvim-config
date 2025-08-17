return {
  "barrett-ruth/live-server.nvim",
  build = "npm install -g live-server",
  config = function()
    require("live-server").setup({
      args = { "--browser=firefox", "--quiet" }
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>ls", ":LiveServerStart<CR>", { desc = "Start Live Server" })
    vim.keymap.set("n", "<leader>lx", ":LiveServerStop<CR>", { desc = "Stop Live Server" })

    -- Optional: Auto-start when opening HTML files
    -- vim.api.nvim_create_autocmd("BufEnter", {
    --   pattern = "*.html",
    --   callback = function()
    --     vim.cmd("LiveServerStart")
    --   end,
    -- })
  end,
  ft = { "html" },
  cmd = { "LiveServerStart", "LiveServerStop" }
}

