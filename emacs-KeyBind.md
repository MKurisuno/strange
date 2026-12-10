### Eglot

M-. : xref-find-definitions  
M-, : xref-go-back  
M-? : xref-find-reference  
C-M-. : xref-apropros  
C-h-. : Display-local-help  
C-c a : Eglot-Rename  
C-c i : Completion at point

### Eldoc-box

C-c d : eldoc-box-help-at-point

## consult

C-r : consult-history (minibuffer-mode-map)  
C-s : consult-line c/consult-line  
C-x b : consult-buffer  
C-x p b : consult-project-buffer  
M-g g : consult-goto-line  
M-g i : consult-imenu  
M-g f : consult-flymake  
C-u C-s : at-point iserch-forward  
C-M-s s : iserch-forward  
C-M-s C-s : iserch-forward-regexp  
C-M-s r : consult-ripgrep  
C-M-s d : consult-fd

### affe

C-M-s g : affe-grep  
C-M-s f : affe-find

# puni

C-M-f : puni-forward-sexp ;次のSexpの末尾まで進む  
C-M-b : puni-backward-sexp ;前のSexpのまで戻る  
C-M-a : puni-beginning-of-sexp ;(S式)の先頭まで移動  
C-M-e : puni-end-of-sexp ;(S式)の末尾まで移動  
C-M-u : backward-up-list ;( )内にあるとき( )の先頭に移動  
C-M-d : backward-down-list ;次の( )内に移動  
M-) : puni-syntactic-forward-punct ;次の句読点(punctuation)までJamp  
M-( : puni-syntactic-backward-punct ;前の句読点(punctuation)までJamp  
M-f : forward-word (global-map) ; Ctrl+<right>  
M-b : backward-word (global-map) ; Ctrl+<left>  
M-{ : backword-paragraph ; 次のパラグラフ先頭へ Ctrl+<up>  
M-} : forward-paragraph ; 前のパラグラフ先頭へ Ctrl+<down>  
C-c } : puni-slurp-forward ; (a) b -> (a b) ; slurp = 括弧内へ取り込む  
C-c { : puni-slurp-backward ; a (b) -> (a b) ;  
C-c < : puni-barf-forward ; (a b) -> (a) b ; barf = 括弧外へ出す  
C-c > : puni-barf-backward ; (a b) -> a (b) ;  
C-c ) : puni-wrap-round ; a -> (a) ; wrap = 括弧を付ける  
C-c ( : puni-splice ; (a) -> a ; splice = 括弧を外す  
M-r : puni-raise ; A(b(x),y) -> b(x) ; raise = 親のS式を現在のS式で変換  
M-U : puni-splice-killing-backward  
M-z : puni-squeeze ; foo (bar) baz -> { + C-y + } -> foo {bar} baz  
*sexp = Symbolic-Expression

### tab-bar-mode

C-x t P : Group tabs with [Project name] in project directory.  
C-x t g : Switch Groups.  
S-<backspace> : tab-bar-switch-to-prev-tab.  
C-<tab> : tab-bar-switch-to-next-tab.  
--- default tab-bar key-bind. ---  
C-x t 2 : New tab.  
C-x t 0 : delete current tab.  
C-x t o : Move next tab.  
C-x t r : Rename Tab-name.  
C-x t G : Make group new tab (require Group name).  
C-x t n : Duplicate.

### Markdown-mode

C-c C-c p : Preview in browser.

### treesit-fold

C-c f t : treesit-fold-toggle.  
C-c f c : treesit-fold-close.  
C-c f o : treesit-fold-open.  
C-c f a : treesit-fold-close-all.  
C-c f A : treesit-fold-open-all.

### dired

| キーバインド | 説明                                                         |
| :----------: | ------------------------------------------------------------ |
|      n       | カーソルを1行下に移動                                        |
|      p       | カーソルを1行上に移動                                        |
|    RET, f    | ファイルを開く                                               |
|      o       | ファイルを別ウィンドウで開く                                 |
|      v       | ファイルをview-modeで開く                                    |
|      m       | ファイルをマークする                                         |
|      u       | カーソル位置のマークを解除する                               |
|      U       | すべてのマークを解除する                                     |
|      C       | マークされたファイルをコピーする                             |
|      D       | マークされたファイルを削除する                               |
|      R       | マークされたファイルを移動する                               |
|      +       | ディレクトリを作成する                                       |
|      q       | diredバッファを閉じる                                        |
|      X       | カーソル位置のファイルに対して任意のシェルコマンドを実行する |
