---@module "lz.n"
---@type lz.n.Spec
return {
  "conform.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  keys = {
    {
      mode = { "n", "v" },
      "<leader>lf",
      function()
        require("conform").format()
      end,
      desc = "Format",
    },
  },
  beforeAll = function()
    vim.opt.formatexpr = function()
      return require("conform").formatexpr()
    end

    local env = os.getenv("DISABLE_AUTOFORMAT")
    vim.g.disable_autoformat = env and env ~= "0"

    vim.api.nvim_create_user_command("FormatBufToggle", function()
      vim.b.disable_autoformat = not vim.b.disable_autoformat
    end, {
      desc = "Toggle buffer autoformat",
    })

    vim.api.nvim_create_user_command("FormatToggle", function()
      vim.g.disable_autoformat = not vim.g.disable_autoformat
      if not vim.g.disable_autoformat then
        for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
          vim.b[bufnr].disable_autoformat = vim.g.disable_autoformat
        end
      end
    end, {
      desc = "Toggle global autoformat",
    })
  end,
  after = function()
    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        markdown = { "oxfmt" },
        sql = { "sql_formatter" },

        html = { "oxfmt" },
        css = { "oxfmt" },
        scss = { "oxfmt" },
        javascript = { "oxfmt" },
        typescript = { "oxfmt" },
        json = { "oxfmt" },
        jsonc = { "oxfmt" },

        ["_"] = { "trim_whitespace", lsp_format = "last" },
      },
      format_on_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
          return
        end
        return { timeout_ms = 500 }
      end,
    })
  end,
}
