set nocompatible              " be iMproved, required

if filereadable(expand("~/.vim/plugins.vim"))
    so ~/.vim/plugins.vim
endif

syntax enable

set backspace=indent,eol,start
set complete=.,w,b,u,U
" set clipboard^=unnamed,unnamedplus
let mapleader = ','
let g:mapleader = ','
set fileencodings=utf-8,gb2312,gb18030,gbk,ucs-bom,cp936,latin1
set enc=utf8
set fencs=utf8,gbk,gb2312,gb18030

set ruler
set number
set mouse=a
set showcmd
set nowrap
set autowriteall

set wildignore=*.exe,*.pyc,*.dll,__pycache__,.git,.DS_Store,*.mp4,*.m4v


"-----Indent-----"
" set foldmethod=indent
" set foldnestmax=2
" nnoremap <Leader>f za
" vnoremap <Leader>f zf

set smarttab
set autoindent

set tabstop=2 " (insert mode) a tab is four spaces
set expandtab
set softtabstop=2 " (insert mode)
set shiftwidth=2 " (normal mode) shift>> autoindent


"-----Visuals-----"
" This is only necessary if you use "set termguicolors"
let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"

set termguicolors
set noshowmode
" set showmode
set laststatus=2

" let g:lightline = {'colorscheme': 'catppuccin_frappe'}
let g:airline_theme = 'catppuccin_frappe'
" colorscheme gruvbox
colorscheme catppuccin_frappe
set background=dark
set t_CO=256

set guioptions-=m
set guioptions-=e
set guioptions-=l
set guioptions-=L
set guioptions-=r
set guioptions-=R
set guioptions-=T
set guioptions-=t

" split border
hi vertsplit guifg=bg guibg=bg

syntax on

"-----Search-----"
set ignorecase
set smartcase
set hlsearch
set incsearch


"-----Bell-----"
set noerrorbells visualbell t_vb=


"-----Split Management-----"
set splitbelow
set splitright
nmap <C-H> <C-W>h
nmap <C-J> <C-W>j
nmap <C-K> <C-W>k
nmap <C-L> <C-W>l
nmap <silent> <Leader>h <C-W>10<
nmap <silent> <Leader>d <C-W>10+
nmap <silent> <Leader>u <C-W>10-
nmap <silent> <Leader>l <C-W>10>
nmap <silent> <Leader>= <C-W>=


"-----Mappings-----"
imap jj <Esc>
imap <Leader>w <Esc>:w<cr>
nmap <Leader>w :w<cr>
nmap <Leader>wq :wq<cr>
nmap <Leader>ev :tabedit $MYVIMRC<cr>
nmap <Leader>plugin :tabedit ~/.vim/plugins.vim<cr>
nmap <Leader><space> :nohlsearch<cr>
nmap <Leader>cd :cd %:p:h<cr>:pwd<cr> " Auto change directory to match current file ,cd

" NerdTree
nmap <Leader>1 :NERDTreeToggle<cr>

" Tab related
nmap <Leader>n gt

" Ale
nmap <silent> <Leader>e <Plug>(ale_next_wrap)
nmap <F9> :ALEFix<cr>
nmap <Leader>o :ALEFix<cr>
nmap <Leader>db :ALEDetail<cr>


"-----Sort Lines According to Length-----"
vmap <Leader>sort ! awk '{ print length(), $0 \| "sort -n \| cut -d\\  -f2-" }'<cr>


"-----Plugins-----"
"===NERDTree==="
let NERDTreeHijackNetrw = 0
let NERDTreeIgnore=['\.pyc$', '\~$'] "ignore files in NERDTree

"===indentLine=="
let g:indentLine_enabled = 1
autocmd Filetype json let g:indentLine_enabled = 0

"===vim-snippets==="
let g:UltiSnipsExpandTrigger="<Leader><Tab>"
let g:UltiSnipsJumpForwardTrigger="<C-j>"
let g:UltiSnipsJumpBackwardTrigger="<C-k>"
let g:UltiSnipsEditSplit="vertical"
let g:snips_author="gaieepo"
let g:snips_email="gaieepo@gmail.com"
let g:snips_github="https://github.com/gaieepo"
" let g:ultisnips_python_style="doxygen"

"===ale==="
" vim-lsp:
" if executable('ruff')
"     au User lsp_setup call lsp#register_server({
"         \ 'name': 'ruff',
"         \ 'cmd': {server_info->['ruff', 'server']},
"         \ 'allowlist': ['python'],
"         \ 'workspace_config': {},
"         \ })
" endif
let g:ale_open_list = 0
let g:ale_sign_column_always = 1
let g:ale_set_highlights = 0
let g:ale_virtualtext_cursor = 'disabled'
let g:ale_linters = {'python': ['ruff']}
let g:ale_fixers = {'*': ['remove_trailing_lines', 'trim_whitespace'], 'python': ['ruff', 'ruff_format'], 'rust': ['rustfmt']}
let g:ale_cpp_cc_options = '-std=c++17 -Wall'
let g:ale_echo_msg_format = '[%severity%] %code%: %s [%linter%]'
let g:ale_completion_enabled = 1

"===python-mode==="
let g:pymode_warning = 0
let g:pymode_trim_whitespaces = 1
let g:pymode_options = 1
let g:pymode_options_colorcolumn = 1
let g:pymode_options_max_line_length = 120
let g:pymode_quickfix_minheight = 3
let g:pymode_quickfix_maxheight = 5
let g:pymode_python = 'python3'
let g:pymode_indent = 1
let g:pymode_folding = 0
let g:pymode_motion = 1
let g:pymode_doc = 1
let g:pymode_doc_bind = 'K'
let g:pymode_virtualenv = 0
let g:pymode_virtualenv_path = '.venv'
let g:pymode_run = 1 " <Leader>r
let g:pymode_breakpoint = 1 "<leader>b
let g:pymode_breakpoint_cmd = 'import pdb; pdb.set_trace()  # fmt:skip' "<leader>b
let g:pymode_lint = 0
""启用python语法检查
"let g:pymode_lint = 1
""修改后保存时进行检查
"let g:pymode_lint_on_write = 0
""编辑时进行检查
"let g:pymode_lint_on_fly = 0
"let g:pymode_lint_checkers = ['pyflakes', 'pep8']
""发现错误时不自动打开QuickFix窗口
"let g:pymode_lint_cwindow = 0
""侧边栏不显示python-mode相关的标志
"let g:pymode_lint_signs = 0
""let g:pymode_lint_todo_symbol = 'WW'
""let g:pymode_lint_comment_symbol = 'CC'
""let g:pymode_lint_visual_symbol = 'RR'
""let g:pymode_lint_error_symbol = 'EE'
""let g:pymode_lint_info_symbol = 'II'
""let g:pymode_lint_pyflakes_symbol = 'FF'
""启用重构
"let g:pymode_rope = 1
""不在父目录下查找.ropeproject，能提升响应速度
"let g:pymode_rope_lookup_project = 0
""光标下单词查阅文档
"let g:pymode_rope_show_doc_bind = '<C-c>d'
""项目修改后重新生成缓存
"let g:pymode_rope_regenerate_on_write = 1
""开启补全，并设置<C-Tab>为默认快捷键
"let g:pymode_rope_completion = 1
"let g:pymode_rope_complete_on_dot = 1
"let g:pymode_rope_completion_bind = '<C-Tab>'
""<C-c>g跳转到定义处，同时新建竖直窗口打开
"let g:pymode_rope_goto_definition_bind = '<C-c>g'
"let g:pymode_rope_goto_definition_cmd = 'vnew'
""重命名光标下的函数，方法，变量及类名
"let g:pymode_rope_rename_bind = '<C-c>rr'
""重命名光标下的模块或包
"let g:pymode_rope_rename_module_bind = '<C-c>r1r'
""开启python所有的语法高亮
"let g:pymode_syntax = 1
"let g:pymode_syntax_all = 1
""高亮缩进错误
"let g:pymode_syntax_indent_errors = g:pymode_syntax_all
""高亮空格错误
"let g:pymode_syntax_space_errors = g:pymode_syntax_all

"===ale==="
" let g:user_emmet_leader_key='<C-L>'
" let g:user_emmet_install_global = 0
" autocmd FileType html,css,js EmmetInstall


"-----Remove trailing space and lines-----"
function! <SID>StripTrailingWhitespaces()
    let l = line(".")
    let c = col(".")
    %s/\s\+$//e
    call cursor(l, c)
endfun
autocmd BufWritePre * :call <SID>StripTrailingWhitespaces()"

function! TrimEndLines()
    let save_cursor = getpos(".")
    :silent! %s#\($\n\s*\)\+\%$##
    call setpos('.', save_cursor)
endfunction
autocmd BufWritePre * :call TrimEndLines()


"-----Auto-Commands-----"
augroup autosourcing
	autocmd!
	autocmd BufWritePost .vimrc source %
augroup END

"-----Quickly Run-----"
" nmap <F5> :call CompileRunGcc()<CR>
"     func! CompileRunGcc()
"         exec "w"
" if &filetype == 'c'
"             exec "!g++ % -o %<"
"             exec "!time ./%<"
" elseif &filetype == 'cpp'
"             exec "!g++ % -o %<"
"             exec "!time ./%<"
" elseif &filetype == 'cc'
"             exec "!g++ % -o %<"
"             exec "!time ./%<"
" elseif &filetype == 'java'
"             exec "!javac %"
"             exec "!time java %<"
" elseif &filetype == 'sh'
"             :!time bash %
" elseif &filetype == 'python'
"             exec "!time python %"
" elseif &filetype == 'html'
"             exec "!firefox % &"
" elseif &filetype == 'go'
"     "        exec "!go build %<"
"             exec "!time go run %"
" elseif &filetype == 'md'
"             exec "!~/.vim/markdown.pl % > %.html &"
"             exec "!firefox %.html &"
" endif
"     endfunc


"-----Machine-local overrides (file is not tracked in git)-----"
if filereadable(expand("~/.vim/local.vim"))
    so ~/.vim/local.vim
endif
