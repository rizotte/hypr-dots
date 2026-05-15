local keymap = vim.keymap

-- nvim-tree
keymap.set("n", "<leader>t", ":NvimTreeToggle<CR>", { desc = "открыть дерево" })
keymap.set("n", "<leader>tf", ":NvimTreeFocus<CR>", { desc = "фокус на дереве" })

-- telescope
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "поиск файлов" })
keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "поиск по тексту" })

-- bufferline (переключение вкладок)
keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "следующая вкладка" })
keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "предыдущая вкладка" })

-- закрытие текущей вкладки (через пробел + x, например)
keymap.set("n", "<leader>x", ":bd<CR>", { desc = "закрыть вкладку" })

-- быстрый выход из инсерт мода на jj
keymap.set("i", "jj", "<ESC>")

-- бинды для Trouble (просмотр ошибок lsp)
keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "ошибки в проекте" })
keymap.set("n", "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "ошибки в файле" })

-- toggleterm
keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "открыть терминал" })

-- быстрая команда для запуска Python файла
keymap.set("n", "<leader>py", "<cmd>TermExec cmd='python %'<cr>", { desc = "запустить python" })

-- запуск текущего файла или выделенного кода
keymap.set("v", "<leader>r", ":SnipRun<cr>", { desc = "запустить выделение" })
keymap.set("n", "<leader>r", ":%SnipRun<cr>", { desc = "запустить файл" })

-- очистить все аннотации SnipRun
keymap.set("n", "<leader>rc", "<cmd>SnipReset<cr>", { desc = "убрать мусор sniprun" })

-- очистить поиск на пробел + h
keymap.set("n", "<leader>h", ":nohlsearch<CR>", { desc = "убрать подсветку поиска" })

-- или на Esc (нажимаешь дважды Esc и подсветка пропадает)
keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "сброс поиска на Esc" })

-- поиск слова в текущем буфере (файле)
keymap.set("n", "<leader>fb", "<cmd>Telescope current_buffer_fuzzy_find<cr>", { desc = "поиск в файле" })
