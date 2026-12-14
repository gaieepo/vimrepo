filetype off                  " required

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'VundleVim/Vundle.vim'

" Editing
Plugin 'tpope/vim-vinegar'
Plugin 'tpope/vim-surround'
Plugin 'jiangmiao/auto-pairs'
Plugin 'Yggdroot/indentLine'

" Snippets / completion
Plugin 'SirVer/ultisnips'
Plugin 'honza/vim-snippets'
Plugin 'ervandew/supertab'

" Linting / diagnostics
Plugin 'dense-analysis/ale'

" UI
Plugin 'itchyny/lightline.vim'

" Plugin 'rust-lang/rust.vim'
" Plugin 'tbastos/vim-lua'

" Extra plugins for this machine only (file is not tracked in git)
if filereadable(expand("~/.vim/plugins.local.vim"))
    so ~/.vim/plugins.local.vim
endif

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
