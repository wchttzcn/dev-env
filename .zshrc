export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

# Skip oh-my-zsh insecure-dir security check (slow disk scan each boot)
ZSH_DISABLE_COMPFIX="true"
DISABLE_COMPFIX="true"

plugins=(zsh-autosuggestions)

bindkey '^ ' autosuggest-accept

# compinit: use cached dump, skip slow security audit (-C); rebuild at most once/24h
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit -C
else
  compinit
fi

source $ZSH/oh-my-zsh.sh
source $HOME/.zsh_profile

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

command -v fnm >/dev/null 2>&1 && eval "$(fnm env --use-on-cd --shell zsh)"

# pq
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# JAVA
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# C & C++
export CPATH="/opt/homebrew/include"
export LIBRARY_PATH="/opt/homebrew/lib"

export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
export LLVM_CONFIG="/opt/homebrew/opt/llvm/bin/llvm-config"
export PATH="/Users/mtezcan/Odin:$PATH"
