return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
      autotag = { enable = true },
      ensure_installed = {
        "html", "css", "scss", "javascript", "typescript", "tsx", "vue", "svelte",
        "lua", "json", "yaml", "toml", "markdown", "markdown_inline", "bash",
        "regex", "graphql", "dockerfile", "vim", "vimdoc", "c", "cpp", "java",
        "python", "rust", "go", "php", "ruby", "sql"
      },
      context_commenting = {
        enable = true,
        enable_autocmd = false,
      },
    })
  end,
}

