-- Documents
-- (~/dotfiles/readmes/toc_nvim.md #options-lua)

vim.opt.encoding     = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.termguicolors = true
vim.cmd("let g:netrw_liststyle = 3")

vim.opt.splitright = true -- 垂直分割時に右に開く
vim.opt.splitbelow = true -- 水平分割時に下に開く
vim.opt.signcolumn = "yes" -- テキストの横揺れ防止のため常時表示
vim.opt.background = "dark"

vim.opt.winblend = 0 -- ウィンドウの透過度
vim.opt.pumblend = 0 -- ポップアップメニューの透過度


local TEXT_WIDTH_GUIDE = { 80, 100, 120 }

vim.opt.tabstop     = 2     -- タブ幅
vim.opt.shiftwidth  = 2     -- 自動インデント幅
vim.opt.expandtab   = true  -- タブをスペースに展開
vim.opt.autoindent  = true  -- 前行のインデントを継続
vim.opt.wrap        = false -- 行の折り返しを無効化
vim.opt.colorcolumn = TEXT_WIDTH_GUIDE

vim.opt.number         = true  -- 行番号表示
vim.opt.relativenumber = true  -- 相対行番号（現在行以外）
vim.opt.cursorline     = true  -- カーソル行の強調
vim.opt.virtualedit    = "block" -- 文字がない場所にも矩形選択で入れるようにする

vim.opt.ignorecase = true -- 検索時に大文字小文字を区別しない
vim.opt.smartcase  = true -- 大文字が含まれる場合は区別する

vim.opt.clipboard:append("unnamedplus") -- システムクリップボードと同期
vim.opt.swapfile  = false              -- スワップファイルを作成しない
vim.opt.backspace = "indent,eol,start" -- 削除キーの挙動を標準的にする


