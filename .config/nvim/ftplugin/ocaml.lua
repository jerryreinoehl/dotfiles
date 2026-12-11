require("lsp").setup("ocamllsp")

vim.keymap.set("n", "<leader>f", function()
  os.execute("ocamlformat --enable-outside-detected-project -i " .. vim.api.nvim_buf_get_name(0))
  vim.cmd.edit()
end)
