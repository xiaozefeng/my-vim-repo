set nocompatible
filetype off

set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'VundleVim/Vundle.vim'
"Plugin 'tpope/vim-fugitive'
" Plugin 'L9'

"Plugin 'mattn/emmet-vim'
Plugin 'scrooloose/nerdtree'
"Bundle 'majutsushi/tagbar'
Plugin 'Lokaltog/vim-powerline'
Plugin 'ervandew/supertab'
Plugin 'fatih/vim-go', { 'tag': '*' }
Plugin 'dyng/ctrlsf.vim'
Plugin 'SirVer/ultisnips'
Plugin 'honza/vim-snippets'
"Plugin 'ryanoasis/vim-devicons'
"Plugin 'yegappan/mru'


Plugin 'majutsushi/tagbar'
Plugin 'Raimondi/delimitMate'
Plugin 'Yggdroot/LeaderF'
" 注释
Plugin 'scrooloose/nerdcommenter'
Plugin 'tarekbecker/vim-yaml-formatter'
Plugin 'ianva/vim-youdao-translater'
Plugin 'airblade/vim-gitgutter'
Plugin 'Chiel92/vim-autoformat'
Plugin 'ycm-core/YouCompleteMe'

"Plugin 'KeitaNakamura/neodark.vim'
Plugin 'crusoexia/vim-monokai'
"Plugin 'acarapetis/vim-colors-github'
"Plugin 'rakr/vim-one'
Plugin 'dracula/vim', { 'name': 'dracula' }
"Plugin 'cormacrelf/vim-colors-github'

Plugin 'iamcco/markdown-preview.vim'
Plugin 'sonph/onehalf', { 'rtp': 'vim' }
Plugin 'morhetz/gruvbox'
Plugin 'dracula/dracula-theme', { 'rtp': 'vim' }
"Plugin 'chriskempson/base16-vim'


"Plugin 'tpope/vim-surround'
" 源码搜索插件
"Plugin 'mileszs/ack.vim'
" 代码快速跳转
Plugin 'ctrlp.vim'

call vundle#end()
filetype plugin indent on
" :PluginList
" :PluginInstall
" :PluginSearch foo
" :PluginClean
"

" 开启语法高亮功能
syntax enable
syntax on
filetype indent on
" vim 自身命令行模式智能补全
set wildmenu
" 禁止折行
set nowrap
set enc=utf-8
set langmenu=zh_CN.UTF-8
set fileencoding=utf-8
set fileencodings=utf-8
" 显示状态栏
set laststatus=2
set nu
set go=
set showcmd
set ruler
" set clipboard+=unnamed
set autoindent
"set number
set autoindent
set smartindent
set smarttab
set tabstop=4
set softtabstop=4
set shiftwidth=4
set helplang=cn
set viminfo+=!
set showmatch
set ignorecase
set autochdir
set magic
set autowrite
set autoread
set showmode
set noswapfile
set hlsearch
set incsearch
set backspace=indent,eol,start
set tags=tags;/



" set cursorcolumn
" set cursorline
" set paste
set shell=/bin/zsh

" spec config
set nobackup
set undofile

if !isdirectory(&undodir)
	call mkdir(&undodir, 'p', 0700)
endif

set undodir=~/.vim/undodir




" set mapleader
let mapleader = ","

" mappings
nmap <Leader>q :q!<CR>
nmap <Leader>w :w<CR>
vmap <Leader>c "+yy
noremap <C-A> <Home>
noremap <C-E> <End>
noremap! <C-A> <Home>
noremap! <C-E> <End>

" veiw 模式下 // 自动查询
vnoremap // y/<c-r>"<cr>

" 光标配置, 区分normal 和insert
let &t_SI = "\<Esc>]50;CursorShape=1\x7"
let &t_SR = "\<Esc>]50;CursorShape=2\x7"
let &t_EI = "\<Esc>]50;CursorShape=0\x7"


" 让配置变更立即生效
autocmd BufWritePost $MYVIMRC source $MYVIMRC



" vim-go settings
let g:go_fmt_command = "goimports"
" vim-go custom mappings
au FileType go nmap <Leader>aa <Plug>(go-implements)
au FileType go nmap <Leader>i <Plug>(go-info)
" au FileType go nmap <Leader>gd <Plug>(go-doc) 
" au FileType go nmap <Leader>gv <Plug>(go-doc-vertical)
"au FileType go nmap <leader>r <Plug>(go-run)
au FileType go nmap <leader>r <Plug>(go-run)
au FileType go nmap <leader>d <Plug>(go-doc-browser)
au FileType go nmap <leader>af :GoFillStruct<CR>


let g:go_autodetect_gopath = 1
let g:go_list_type = "quickfix"
let g:go_version_warning = 1
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_methods = 1
let g:go_highlight_generate_tags = 1

let g:godef_split=2

au FileType go nmap <leader>b <Plug>(go-build)
"au FileType go nmap <leader>t <Plug>(go-test-func)
au FileType go nmap <leader>t :!go test . -v <CR>
" au FileType go nmap <leader>c <Plug>(go-coverage)
" au FileType go nmap <Leader>ds <Plug>(go-def-split)
" au FileType go nmap <Leader>dv <Plug>(go-def-vertical)
" kau FileType go nmap <Leader>dt <Plug>(go-def-tab)
au FileType go nmap <F2> :GoRename 
au FileType go nmap <Leader>c <Plug>(go-callers)
" au FileType go nmap <Leader>p <Plug>(go-import)
"au FileType go nmap <Leader>w :GoImpl t Type io.Writer<CR>


" tagbars config
let g:tagbar_type_go = {
			\ 'ctagstype' : 'go',
			\ 'kinds'     : [
				\ 'p:package',
				\ 'i:imports:1',
				\ 'c:constants',
				\ 'v:variables',
				\ 't:types',
				\ 'n:interfaces',
				\ 'w:fields',
				\ 'e:embedded',
				\ 'm:methods',
				\ 'r:constructor',
				\ 'f:functions'
				\ ],
				\ 'sro' : '.',
				\ 'kind2scope' : {
					\ 't' : 'ctype',
					\ 'n' : 'ntype'
					\ },
					\ 'scope2kind' : {
						\ 'ctype' : 't',
						\ 'ntype' : 'n'
						\ },
						\ 'ctagsbin'  : 'gotags',
						\ 'ctagsargs' : '-sort -silent'
						\ }

" tagbar config
nmap <Leader>tt :TagbarToggle<CR>


" nerdtree config
let NERDChristmasTree = 1
map <Leader>nn :NERDTreeToggle<CR>
map <Leader>nf :NERDTreeFind<CR>
map <F3> :NERDTreeToggle<CR>
let NERDTreeShowBookmarks=1
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
let g:NERDTreeMapActivateNode    = get(g:, 'NERDTreeMapActivateNode',    'l')








"colorscheme github
" let g:airline_theme = "github"
" let g:lightline = { 'colorscheme': 'github' }
" let g:github_colors_soft = 1


" colorscheme one
" let g:one_allow_italics = 1
" set background=light

"colorscheme onehalflight
"let g:lightline = { 'colorscheme': 'onehalfdark' }
"let g:airline_theme='onehalfdark'
"set t_Co=256
" if exists('+termguicolors')
"   let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
"   let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
"   set termguicolors
" endif
"
"colorscheme molokai
"colorscheme dracula
"set background=dark
"let g:molokai_original = 1
"let g:rehash256 = 1
"
"
" gruvbox settings
"let g:gruvbox_italic=1
"set background=dark
"set background=light
set background=dark
" colorscheme gruvbox
colorscheme dracula
" autocmd vimenter * ++nested colorscheme gruvbox

if (empty($TMUX))
  if (has("termguicolors"))
    set termguicolors
  endif
endif

if has('gui_running')
	colorscheme macvim
	set guifont=Fira\ Code:h14
	set background=light
	"colorscheme onehalflight
	let g:lightline = { 'colorscheme': 'onehalfdark' }
    let g:airline_theme='onehalfdark'
	set t_Co=256

	if exists('+termguicolors')
	  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
	  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
	  set termguicolors
	endif
endif


"let g:Powerline_colorscheme='solarized256'


" delimitMate config
" ctrlp config
let g:ctrlp_working_path_mode = 'ra'
"let g:ctrlp_user_command = 'find %s -type f'
set wildignore+=*/tmp/*,*.so,*.swp,*.zip     " MacOSX/Linux
set wildignore+=*\\tmp\\*,*.swp,*.zip,*.exe  " Windows

let g:ctrlp_custom_ignore = '\v[\/]\.(git|hg|svn)$'
let g:ctrlp_custom_ignore = {
  \ 'dir':  '\v[\/]\.(git|hg|svn)$',
  \ 'file': '\v\.(exe|so|dll)$',
  \ 'link': 'some_bad_symbolic_links',
  \ }



" fast edit vimrc
map <Leader>e :e ~/.vimrc<CR>

" nerdcommenter settings
" Add spaces after comment delimiters by default
let g:NERDSpaceDelims = 1

" Use compact syntax for prettified multi-line comments
let g:NERDCompactSexyComs = 1

" Align line-wise comment delimiters flush left instead of following code indentation
let g:NERDDefaultAlign = 'left'

" Set a language to use its alternate delimiters by default
let g:NERDAltDelims_java = 1

" Add your own custom formats or override the defaults
let g:NERDCustomDelimiters = { 'c': { 'left': '/**','right': '*/' } }

" Allow commenting and inverting empty lines (useful when commenting a region)
let g:NERDCommentEmptyLines = 1

" Enable trimming of trailing whitespace when uncommenting
let g:NERDTrimTrailingWhitespace = 1


" Python 
au BufNewFile,BufRead *.py
			\ set tabstop=4
			\ set softtabstop=4
			\ set shiftwidth=4
			\ set textwidth=79
			\ set expandtab
			\ set autoindent
			\ set fileformat=unix


" ctrlsf
nnoremap <Leader>sp :CtrlSF 



" tagbar
nmap <Leader>tt :TagbarToggle<CR>
let g:tagbar_width = 30
let yaml_formatter_indent_collection=1

" leaderfile keybinding setting
let g:Lf_WorkingDirectoryMode = 'Ac'

" 有道词典
"vnoremap <silent> <C-T> :<C-u>Ydv<CR>
"nnoremap <silent> <C-T> :<C-u>Ydc<CR>
noremap <leader>yd :<C-u>Yde<CR>

let g:python3_host_prog="/usr/bin/python3"

nmap     <C-X>f <Plug>CtrlSFPrompt
vmap     <C-X>f <Plug>CtrlSFVwordPath
vmap     <C-X>F <Plug>CtrlSFVwordExec
nmap     <C-X>n <Plug>CtrlSFCwordPath
nmap     <C-X>p <Plug>CtrlSFPwordPath
nnoremap <C-X>o :CtrlSFOpen<CR>
nnoremap <C-X>t :CtrlSFToggle<CR>
inoremap <C-X>t <Esc>:CtrlSFToggle<CR>

" ctrlsf settings
let g:ctrlsf_auto_focus = {
			\ "at": "start"
			\ }

let g:ctrlsf_default_root = 'project'
let g:ctrlsf_search_mode = 'async'
let g:ctrlsf_populate_qflist = 1

" auto format settings
let g:autoformat_verbosemode=1 "开启详细模式便于查错
let g:formatdef_sqlformat = '"sqlformat  --reindent --keywords upper --identifiers lower -"'
let g:formatters_sql = ['sqlformat']

autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab


" ycm settings
let g:ycm_auto_trigger = 1
let g:ycm_key_invoke_completion = '<C-n>'

let g:ycm_key_list_select_completion = ['<Down>']
let g:ycm_key_list_previous_completion = ['<C-p>', '<Up>']
"let g:SuperTabDefaultCompletionType = '<C-n>'

" better key bindings for UltiSnipsExpandTrigger
let g:UltiSnipsExpandTrigger = "<tab>"
let g:UltiSnipsJumpForwardTrigger = "<tab>"
let g:UltiSnipsJumpBackwardTrigger = "<s-tab>"




