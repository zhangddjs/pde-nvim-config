return {
  'echasnovski/mini.files',
  version = '*',
  keys = {
    { "<leader>e", ":lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<cr>:lua MiniFiles.reveal_cwd()<cr>", desc = "MiniFiles" },
  },
  config = function()
    require('mini.files').setup()
    local window_handle
    local mini_files = require("mini.files")

    local group = vim.api.nvim_create_augroup("mini.files", { clear = true })
    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesBufferCreate",
      desc = "define commands/keymaps for mini.files",
      group = group,
      callback = function(args)
        window_handle = vim.api.nvim_get_current_win()
        -- mini_files.open(vim.api.nvim_buf_get_name(0))
        local buf_id = args.data.buf_id
        vim.keymap.set("n", "s", function()
          local entry = mini_files.get_fs_entry()
          if not entry then
            return
          end
          vim.api.nvim_win_call(window_handle, function()
            mini_files.close()
            vim.cmd.vsplit({ args = { entry.path } })
          end)
        end, {
          buffer = buf_id,
          desc = "open from mini.files in vertical split",
        })
      end,
    })
  end
}
