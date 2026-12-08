local l = vim.opt_local
l.wrap = true
l.linebreak = true
l.spell = true
l.spelllang = "en_us"
l.conceallevel = 2
l.textwidth = 0

-- Export this markdown buffer to .docx (provided by nvim-docx, no pandoc needed)
vim.keymap.set("n", "<leader>pd", "<cmd>DocxFromMarkdown<CR>", { buffer = true, desc = "Export to docx" })
vim.keymap.set("n", "<leader>pp", "<cmd>DocxPreview<CR>", { buffer = true, desc = "Docx live preview" })
