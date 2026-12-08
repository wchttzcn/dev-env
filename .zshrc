export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(zsh-autosuggestions)

bindkey '^ ' autosuggest-accept

source $ZSH/oh-my-zsh.sh
source $HOME/.zsh_profile

if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

command -v fnm >/dev/null 2>&1 && eval "$(fnm env --use-on-cd --shell zsh)"

if [[ -n $HOMEBREW_PREFIX ]]; then
  # pq
  export PATH="$HOMEBREW_PREFIX/opt/libpq/bin:$PATH"

  # JAVA
  export PATH="$HOMEBREW_PREFIX/opt/openjdk/bin:$PATH"

  # C & C++
  export CPATH="$HOMEBREW_PREFIX/include"
  export LIBRARY_PATH="$HOMEBREW_PREFIX/lib"

  export PATH="$HOMEBREW_PREFIX/opt/llvm/bin:$PATH"
  export LLVM_CONFIG="$HOMEBREW_PREFIX/opt/llvm/bin/llvm-config"
fi

[ -d "$HOME/Odin" ] && export PATH="$HOME/Odin:$PATH"

# claude work
alias claude-work='CLAUDE_CONFIG_DIR=~/.claude-work claude'


# Defender skips ~/Projects/*/build, so compilers keep their object files there
[ -d "$HOME/Projects/compiler-cache/build" ] && alias odin='TMPDIR=$HOME/Projects/compiler-cache/build/ odin'
