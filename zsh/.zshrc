# Set up the prompt
#
# zshrc Nuc6i5  since 20241116
#               last update 20261120


# PATH   load .zprofile 

# .zshenv
#export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/openssh_agent"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"

# MANPAGER
export MANPAGER='/usr/bin/batcat -l man -p'
# EDITOR
export EDITOR='emacs'
# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# $?=1のときにはzsh_histryにCommandを残さない設定
zshaddhistory() {
  # 履歴に追加せず、一旦変数に保持（1を返すと履歴に入らない）
  _pending_hist="${1%%$'\n'}"
  return 1
}
precmd() {
  local ret=$?
  if [[ -n $_pending_hist ]]; then
    (( ret == 0 )) && print -sr -- "$_pending_hist"
    _pending_hist=
  fi
}
# Keep 1000 lines of history within the shell and save it to ~/.zsh_history:
export HISTCONTROL=ignorespace
export HISTIGNORE="*password*:*token*:*secret*"
export HISTFILE=~/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000

setopt histignorealldups sharehistory
setopt extended_history
setopt hist_allow_clobber
setopt hist_fcntl_lock
setopt hist_find_no_dups       #ラインエディタでヒストリ検索するときに、一度見つかったものは後続で表示しない
setopt hist_ignore_dups        #直前と同じコマンドは履歴に追加しない
setopt hist_ignore_all_dups    #すでに同じコマンドがある場合には古い方を削除して新しい方と残す
setopt hist_ignore_space       #スペースから始まるコマンドは残なさい
setopt hist_no_functions       #関数定義のコマンドを履歴リストに追加しない
setopt hist_no_store           #ヒストリ参照コマンド(fc -l, history) を履歴リストに追加しない
setopt hist_reduce_blanks      #履歴リスト登録時に、コマンドライン中の余分なスペースを削除
setopt HIST_SAVE_NO_DUPS       #履歴ファイルに書き込むとき、重複したイベントを削除

# Use modern completion system
autoload -Uz compinit
compinit

# zstyle :completion:<function>:<completer>:<command>:<argument>:<tag>
# completion:Func:Completer:Cmd-or-Context:Arg:Tag  
zstyle ':completion:*' verbose yes
zstyle ':completion:*' menu true
zstyle ':completion:*:*:rm:*:*' menu false
#zstyle ':completion:*:warnings' format ' %F{#50fa7b}-- no matches found --%f'
zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
#zstyle ':completion:*:(cd|less):*' maticher 'm:{a-z}={A-Z}'
#zstyle ':completion:*:setopt:*' menu true select 
#zstyle ':completion:*' file-list all
#zstyle ':completion:*:*:*:*:descriptions' format '%F{green}-- %d --%f'
#zstyle ':completion:*:*:*:*:corrections' format '%F{yellow}!- %d (errors: %e) -!%f'
#zstyle ':completion:*:messages' format ' %F{purple} -- %d --%f'
#zstyle ':completion:*:descriptions' format '%U%K{yellow} %F{green}-- %F{red} %BNICE!1! %b%f %d --%f%k%u'
#zstyle ':completion:*:descriptions' format '%U%K{#282a36} %F{#bd93f9}-- %F{#ff79c6} %B ooooo  %b%f %F{#f8f8f2}%d --%f%k%u'
#zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
#zstyle ':completion:*' squeeze-slashes true
#zstyle ':completion:*' completer _expand _complete _correct _approximate
#zstyle ':completion:*' format 'Completing %d'
#zstyle ':completion:*' group-name ''
#eval "$(dircolors -b)"
#zstyle ':completion:*' list-colors ''
#zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
#zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
#zstyle ':completion:*' use-compctl false
#zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
#zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'


# alias
alias lo='exit'
alias bd='cd $OLDPWD'
alias dir='dir --color=auto'
# Dracula theme for GNU grep - https://draculatheme.com/grep
export GREP_COLORS="mt=1;38;2;255;85;85:fn=38;2;255;121;198:ln=38;2;80;250;123:bn=38;2;80;250;123:se=38;2;139;233;253"
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias rgrep='egrep --color=auto'
alias grep='grep --color=auto'
#export GREP_COLORS='ms=1;3;38;2;255;135;190:mc=1;3;38;2;255;135;190:sl=38;2;189;147;249:cx=38;2;135;175;255:fn=38;2;189;147;249:ln=38;2;80;250;123:bn=38;2;80;250;123:se=38;2;98;114;164'

alias e='emacs'
alias ps='grc ps'

# ls exchenge to colorls 
export LS_COLORS='di=01;38;5;141:ln=01;38;5;117:so=01;38;5;212:pi=38;5;215:ex=01;38;5;84:bd=38;5;215:cd=38;5;215:*.tgz=01;38;5;203:*.gz=01;38;5;203:*.zip=01;38;5;203:*.bz2=01;38;5;203:*.xz=01;38;5;203:*.jpg=01;38;5;212:*.jpeg=01;38;5;212:*.png=01;38;5;212:*.gif=01;38;5;212:*.mp3=01;38;5;215:*.mp4=01;38;5;215:*.mkv=01;38;5;215:*.pdf=01;38;5;141:*.md=01;38;5;117:*.txt=38;5;255'
alias ls='/bin/ls --color=auto'
alias l='/bin/ls --color=auto -lF'
alias la='/bin/ls --color=auto -a'
alias ll='/bin/ls --color=auto -alF'
alias lx='/bin/ls --color=auto -aF'
# colorls ちょっと使いにくい
alias lc='colorls'
alias lcl='colorls -l --almost-all --sd'     # 詳細リスト ＋ 隠しファイル
alias lca='colorls --almost-all'        # グリッド表示 ＋ 隠しファイル
alias lct='colorls --tree'              # ツリー
alias lcg='colorls --gs'
alias lcf='colorls -lrt file_sizes'

export LESS="-R"

#lessをbatに変更
if command -v batcat &>/dev/null; then
   alias bat='/usr/bin/batcat'
   alias less='bat'
fi

#--- --- --- --- --- --- --- --- --- --- --- ---
#  ZINIT 
#--- --- --- --- --- --- --- --- --- --- --- ---
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions
zinit light zdharma/history-search-multi-word
zinit light dracula/zsh


#--- --- --- --- --- --- --- --- --- --- --- --- --- ---
#    fzfの設定
#          if fzf is exist, then execute.
#--- --- --- --- --- --- --- --- --- --- --- --- --- ---
if command -v fzf &>/dev/null; then 
   export FZF_DEFAULT_OPTS_01='--height 40% --reverse --border --preview-window=:hidden'
   export FZF_DEFAULT_OPTS_02='--color=fg:#f8f8f2,bg:#282a36,hl:#bd93f9 --color=fg+:#f8f8f2,bg+:#44475a,hl+:#bd93f9 --color=info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6 --color=marker:#ff79c6,spinner:#ffb86c,header:#6272a4'
   export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS_01 $FZF_DEFAULT_OPTS_02" 
   eval "$(fzf --zsh)"
fi


# Dracula zsh
 DRACULA_DISPLAY_GIT=1
 DRACULA_DISPLAY_TIME=1
 DRACULA_TIME_FORMAT="%Y/%m/%d %-H:%M"
 DRACULA_DISPLAY_CONTEXT=0
 DRACULA_DISPLAY_FULL_CWD=1
 #DRACULA_ARROW_ICON="->λ "
 DRACULA_ARROW_ICON="➡ "
 DRACULA_DISPLAY_NEW_LINE=1


 
# Dracula-zsh-syntax-highlighting
#ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
#ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets cursor)
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main cursor)
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[comment]='fg=#6272A4'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#50FA7B'
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#50FA7B'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#50FA7B'
ZSH_HIGHLIGHT_STYLES[function]='fg=#50FA7B'
ZSH_HIGHLIGHT_STYLES[command]='fg=#50FA7B'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#50FA7B,italic'
ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#FFB86C,italic'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#FFB86C'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#FFB86C'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#BD93F9'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#8BE9FD'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#8BE9FD'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#8BE9FD'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[command-substitution-quoted]='fg=#F1FA8C'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-quoted]='fg=#F1FA8C'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#F1FA8C'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#FF5555'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#F1FA8C'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#FF5555'
ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#F1FA8C'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#FF5555'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[assign]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF5555'
ZSH_HIGHLIGHT_STYLES[path]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=#FF79C6'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#BD93F9'

ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=?'
ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]='fg=?'
ZSH_HIGHLIGHT_STYLES[process-substitution]='fg=?'
ZSH_HIGHLIGHT_STYLES[arithmetic-expansion]='fg=?'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#FF5555'

ZSH_HIGHLIGHT_STYLES[redirection]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#F8F8F2'
ZSH_HIGHLIGHT_STYLES[default]='fg=#F8F8F2'
#ZSH_HIGHLIGHT_STYLES[cursor]='standout'
ZSH_HIGHLIGHT_STYLES[cursor]='bg=blue'
# マッチしない括弧
ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=red,bold'
# 括弧の階層
ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=blue,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=yellow,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-5]='fg=cyan,bold'
# カーソルがある場所の括弧にマッチする括弧
ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'

   
