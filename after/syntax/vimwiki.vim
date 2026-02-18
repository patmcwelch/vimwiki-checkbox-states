" Custom checkbox state highlighting for vimwiki
" These run after vimwiki's built-in syntax so they take priority

" Match just the bracket-marker, not the full line (full-line dim for [X]/[-]
" is handled by vimwiki's VimwikiCheckBoxDone group already)
syntax match VimwikiCBInProgress /\[\/\]/ containedin=ALL
syntax match VimwikiCBDeferred   /\[>\]/  containedin=ALL

highlight VimwikiCBInProgress ctermfg=3   guifg=#e5c07b  " yellow — started
highlight VimwikiCBDeferred   ctermfg=33  guifg=#61afef  " blue — deferred
