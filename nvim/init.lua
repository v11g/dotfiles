-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- dsl - structurizr
vim.filetype.add({
  extension = {
    dsl = "structurizr",
  },
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = "structurizr",
  callback = function()
    vim.bo.commentstring = "# %s"
  end,
})
