call plug#begin('~/.vim/plugged')

Plug 'Yggdroot/LeaderF', { 'do': ':LeaderfInstallCExtension' }
Plug 'airblade/vim-gitgutter'
Plug 'ap/vim-buftabline'
Plug 'arthurxavierx/vim-caser'
Plug 'chaoren/vim-wordmotion'
Plug 'cohama/lexima.vim'
Plug 'diartyz/vim-utils'
Plug 'dstein64/vim-startuptime', { 'on': 'StartupTime' }
Plug 'dyng/ctrlsf.vim'
Plug 'easymotion/vim-easymotion', { 'on': '<Plug>(easymotion-overwin-f2)' }
Plug 'inkarkat/vim-AdvancedSorters' | Plug 'inkarkat/vim-ingo-library'
Plug 'inkarkat/vim-ReplaceWithRegister'
Plug 'junegunn/vim-easy-align'
Plug 'kana/vim-textobj-entire' | Plug 'kana/vim-textobj-user'
Plug 'lambdalisue/vim-fern' | Plug 'lambdalisue/vim-fern-git-status' | Plug 'lambdalisue/vim-fern-renderer-nerdfont' | Plug 'lambdalisue/vim-glyph-palette' | Plug 'lambdalisue/vim-nerdfont'
Plug 'machakann/vim-highlightedyank'
" Plug 'mattn/emmet-vim'
Plug 'mbbill/undotree'
Plug 'mg979/vim-visual-multi'
Plug 'michaeljsmith/vim-indent-object'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'nelstrom/vim-visual-star-search'
Plug 'ntpeters/vim-better-whitespace'
Plug 'ojroques/vim-oscyank', { 'branch': 'main' }
Plug 'osyo-manga/vim-over'
Plug 'sainnhe/everforest'
Plug 'svermeulen/vim-subversive' | Plug 'tpope/vim-abolish'
Plug 'tommcdo/vim-exchange'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-eunuch'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-obsession' | Plug 'dhruvasagar/vim-prosession'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-unimpaired'
Plug 'vim-scripts/BufOnly.vim'
Plug 'wellle/targets.vim'
Plug 'wsdjeg/vim-fetch'

call plug#end()

" general
set clipboard=unnamed,unnamedplus
" set fileencodings=utf-8,gb2312
set foldlevel=99
set foldmethod=indent
set hidden
set mouse=a
set noswapfile
set ttimeoutlen=0
set undodir=/tmp//
set undofile
set updatetime=300
" set wildignore=*/dist/*,*/node_modules/*
augroup RefuseLargeFile
  autocmd!
  autocmd BufReadPre * if getfsize(expand('<afile>')) > 10*1024*1024 | throw 'Refused: ' . expand('<afile>') . ' is too large' | endif
augroup END
if exists('$WSL_DISTRO_NAME') && executable('clip.exe')
  augroup WSLYank
    autocmd!
    autocmd TextYankPost * if v:event.operator ==# 'y' | call system('clip.exe', @0) | endif
  augroup END
endif

" mapping
command! -nargs=0 Code exe "silent !code '" . getcwd() . "' --goto '" . expand("%") . ":" . line(".") . ":" . col(".") . "'" | redraw!
command! -nargs=0 E :edit $MYVIMRC
command! -nargs=0 Q :qa!
command! -nargs=0 R :update|source $MYVIMRC
command! -nargs=0 W :noautocmd wall
let mapleader = ' '
inoremap <c-a> <c-o>I
inoremap <c-e> <c-o>A
function! s:yank_ref(visual) abort
  if a:visual
    let l:lines = [line("'<"), line("'>")]
    let l:text = expand('%') . ':' . min(l:lines) . '-' . max(l:lines)
  else
    let l:text = expand('%') . ':' . line('.')
  endif
  if has('clipboard_working')
    call setreg('+', l:text)
  endif
  call OSCYank(l:text)
  call system('tmux send-keys -t "{last}" -l ' . shellescape(l:text))
  call system('tmux select-pane -t "{last}"')
endfunction
nnoremap <bs> :nohlsearch<cr>:match none<cr>
nnoremap <c-h> :nohlsearch<cr>:match none<cr>
nnoremap <leader><leader>d :bd!<cr>
nnoremap <leader><leader>q :q!<cr>
nnoremap <leader><leader>s :noautocmd update<cr>
nnoremap <leader>d :bd<cr>
nnoremap <leader>m :match IncSearch /\<<c-r><c-w>\>/<cr>
nnoremap <leader>q :q<cr>
nnoremap <leader>s :update<cr>
nnoremap <leader>x :BufOnly<cr>
nnoremap <leader>y :call <sid>yank_ref(0)<cr>
xnoremap <leader>y :<c-u>call <sid>yank_ref(1)<cr>
nnoremap cp :let @+=expand("%:p")<cr>:OSCYankRegister +<cr>
nnoremap cy :let @+=expand("%")<cr>:OSCYankRegister +<cr>
nnoremap $ g_
xnoremap $ g_
nnoremap g_ $
xnoremap g_ $
nnoremap 0 ^
xnoremap 0 ^
nnoremap ^ 0
xnoremap ^ 0
if has("gui_running")
  cnoremap <a-v> <c-r>+
  inoremap <a-v> <c-r>+
endif

" search
set hlsearch
set ignorecase
set incsearch

" syntax
augroup ets_filetype
  autocmd!
  autocmd BufRead,BufNewFile *.ets setfiletype typescript
augroup END

" tab
set breakindent
set expandtab
set shiftround
set shiftwidth=0
set tabstop=2

" ui
set background=light
set colorcolumn=80,120
set cursorline
set number
set termguicolors
filetype plugin indent on
syntax enable
if has("gui_running")
  set columns=999
  set guifont=FiraCode\ Nerd\ Font\ Mono:h11
  set guioptions-=L
  set guioptions-=R
  set guioptions-=T
  set guioptions-=b
  set guioptions-=l
  set guioptions-=m
  set guioptions-=r
  set lines=999
endif
if version>=901
  set jumpoptions=stack
endif

" buftabline
let g:buftabline_indicators = 1
let g:buftabline_numbers = 2
let g:buftabline_show = 1
nmap <leader>1 <Plug>BufTabLine.Go(1)
nmap <leader>2 <Plug>BufTabLine.Go(2)
nmap <leader>3 <Plug>BufTabLine.Go(3)
nmap <leader>4 <Plug>BufTabLine.Go(4)
nmap <leader>5 <Plug>BufTabLine.Go(5)
nmap <leader>6 <Plug>BufTabLine.Go(6)
nmap <leader>7 <Plug>BufTabLine.Go(7)
nmap <leader>8 <Plug>BufTabLine.Go(8)
nmap <leader>9 <Plug>BufTabLine.Go(9)
nmap <leader>0 <Plug>BufTabLine.Go(10)

" caser
let g:caser_prefix = '<leader>c'

" ctrlsf
let g:ctrlsf_auto_focus = {
      \ 'at' : 'start',
      \ }
let g:ctrlsf_extra_backend_args = {
      \ 'ag': '--hidden --ignore-dir .git/ --nocolor',
      \ 'rg': '--hidden -g "!.git/" --color=never',
      \ }
let g:ctrlsf_populate_qflist = 1
nnoremap <c-s> :CtrlSFToggle<cr>
xnoremap <c-s> :<c-u>CtrlSFToggle<cr>
nmap <leader>f <Plug>CtrlSFPrompt
xmap <leader>f <Plug>CtrlSFVwordPath

" easyalign
nmap ga <Plug>(EasyAlign)
xmap ga <Plug>(EasyAlign)

" easymotion
let g:EasyMotion_smartcase = 1
nmap s <Plug>(easymotion-overwin-f2)

" " emmet
" imap <expr><c-y> pumvisible() ? "\<c-y>\<Plug>(emmet-expand-abbr)" : "\<Plug>(emmet-expand-abbr)"
" let g:user_emmet_expandabbr_key = '<c-y>'
" let g:user_emmet_leader_key = '<c-a>'
" let g:user_emmet_next_key = '<c-j>'
" let g:user_emmet_prev_key = '<c-k>'

" everforest
let g:everforest_background = 'hard'
let g:everforest_better_performance = 1
let g:everforest_diagnostic_line_highlight = 1
let g:everforest_disable_italic_comment = 1
let g:everforest_ui_contrast = 1
if !has("gui_running")
  let g:everforest_transparent_background = 0
endif

" fern
augroup fern_settings
  autocmd!
  autocmd FileType fern call glyph_palette#apply()
  autocmd FileType fern call s:fern_my_settings()
augroup END
function! s:fern_my_settings() abort
  setlocal nonumber
  nmap <buffer> q :q<cr>
  nmap <buffer> <c-e> :q<cr>
  nmap <buffer> R <Plug>(fern-action-redraw)
  nmap <buffer> h <Plug>(fern-action-collapse)
  nmap <buffer> l <Plug>(fern-action-open-or-expand)
  nmap <buffer> o <Plug>(fern-action-open:drop)
  nmap <buffer> <cr> <Plug>(fern-action-open:drop):1wincmd c<cr>
  nmap <buffer> a <Plug>(fern-action-new-path)
  nmap <buffer> cc <Plug>(fern-action-rename)
  nmap <buffer> dd <Plug>(fern-action-move)
  nmap <buffer> yy <Plug>(fern-action-clipboard-copy)
  nmap <buffer> cp <Plug>(fern-action-yank:path)
  nmap <buffer> p <Plug>(fern-action-clipboard-paste)
  nmap <buffer> D <Plug>(fern-action-trash)
  nmap <buffer> v <Plug>(fern-action-mark:toggle)j
  nmap <buffer> V <Plug>(fern-action-mark:toggle)k
  nmap <buffer> C <Plug>(fern-action-mark:clear)
endfunction
let g:fern#default_hidden = 1
let g:fern#renderer = 'nerdfont'
let g:fern_disable_startup_warnings = 1
nnoremap <c-e> :Fern . -drawer -keep -width=39 -reveal=%<cr>
xnoremap <c-e> :<c-u>Fern . -drawer -keep -width=39 -reveal=%<cr>

" fugitive
nnoremap <leader>gb :G blame<cr>
nnoremap <leader>gh :Gclog<cr>
xnoremap <leader>gh :Gclog<cr>

" highlightedyank
let g:highlightedyank_highlight_duration = 300

" indent
let g:indent_guides_auto_colors = 0
let g:indent_guides_enable_on_vim_startup = 1
let indent_guides_guide_size = 1

" leaderf
let g:Lf_CommandMap = {'<c-j>': ['<c-n>'], '<c-k>': ['<c-p>'], '<down>': ['<c-j>'], '<up>': ['<c-k>'], '<c-p>': ['<c-l>']}
let g:Lf_ShortcutB = "<leader>a"
let g:Lf_ShortcutF = "<c-p>"
let g:Lf_ShowHidden = 1
let g:Lf_WindowPosition = 'popup'
xnoremap <c-p> :<c-u>Leaderf file<cr>

" lexima
let g:lexima_accept_pum_with_enter = 0
let g:lexima_map_escape = ''

" multi cursor
let g:VM_maps = {}
let g:VM_maps['Visual Cursors'] = '<c-l>'

" oscyank
if (getenv('SSH_TTY') != v:null && !has('clipboard_working'))
  let s:VimOSCYankPostRegisters = ['', '+', '*']
  function! s:VimOSCYankPostCallback(event)
    if a:event.operator == 'y' && index(s:VimOSCYankPostRegisters, a:event.regname) != -1
      call OSCYankRegister(a:event.regname)
    endif
  endfunction
  augroup VimOSCYankPost
    autocmd!
    autocmd TextYankPost * call s:VimOSCYankPostCallback(v:event)
  augroup END
endif

" subversive
nmap gs <plug>(SubversiveSubvertWordRange)
xmap gs <plug>(SubversiveSubvertRange)

" targets
augroup targets_user_mappings
  autocmd!
  autocmd User targets#mappings#user call targets#mappings#extend({
        \ 'a': {'argument': [{'o': '[{(<[]', 'c': '[]>)}]', 's': ','}]},
        \ 'b': {'pair': [{'o':'(', 'c':')'}]},
        \ })
augroup END
let g:targets_seekRanges = 'cc cr cb cB lc ac Ac lr lb ar ab lB Ar aB Ab AB'

" undotree
let g:undotree_SetFocusWhenToggle = 1
nnoremap <leader>u :UndotreeToggle<cr>

" wordmotion
let g:wordmotion_prefix = '<leader>'

colorscheme everforest
highlight Visual cterm=NONE ctermbg=241 gui=NONE guibg=#665c54
highlight link BufTabLineCurrent Underlined
highlight link BufTabLineFill Normal
highlight link BufTabLineHidden Normal
highlight link VM_Mono DiffAdd
