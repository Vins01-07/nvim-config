local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Window navigation
map('n', '<C-k>', '<C-w>k', opts)
map('n', '<C-j>', '<C-w>j', opts)
map('n', '<C-h>', '<C-w>h', opts)
map('n', '<C-l>', '<C-w>l', opts)

-- Clear highlight
map('n', '<leader>h', ':nohlsearch<CR>', opts)

-- Live-server
map('n', '<leader>ls', function()
  vim.cmd("!live-server %:p:h &")
end, { desc = "Start live-server", noremap = true, silent = true })

map('n', '<leader>ob', function()
  vim.cmd("!xdg-open %")
end, { desc = "Open HTML in browser", noremap = true, silent = true })

map('n', '<leader>lt', function()
  vim.cmd("split | terminal live-server %:p:h")
end, { desc = "Live-server in split", noremap = true, silent = true })

-- Run current file based on filetype
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "typescript", "python", "cpp", "c", "java", "sh", "lua" },
  callback = function()
    local ft = vim.bo.filetype

    local run_cmds = {
      javascript = "node %s",
      typescript = "ts-node %s",
      python     = "python3 %s",
      cpp        = "g++ %s -o /tmp/a.out && /tmp/a.out",
      c          = "gcc %s -o /tmp/a.out && /tmp/a.out",
      java       = "javac %s && java %s",
      sh         = "bash %s",
      lua        = "lua %s",
    }

    local run = run_cmds[ft]
    if run then
      map("n", "<leader>rr", function()
        local filename = vim.fn.expand("%")
        vim.cmd("w")  -- Save the file
        if ft == "java" then
          local mainClass = vim.fn.expand("%:t:r") -- filename without extension
          vim.cmd("split | terminal javac " .. filename .. " && java " .. mainClass)
        else
          vim.cmd("split | terminal " .. string.format(run, filename))
        end
      end, { desc = "Run " .. ft .. " file", noremap = true, silent = true, buffer = true })
    end
  end,
})

