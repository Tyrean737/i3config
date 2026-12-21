# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /home/tobias/.config/zsh-config/config.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Add DIRs to PATH
PATH=$PATH:~/.local/bin/:~/.scripts/

# Import colorscheme from 'wal' asynchronously
# &   # Run the process in the background.
# ( ) # Hide shell job control messages.
(cat ~/.cache/wal/sequences &)

alias ls='ls --color=auto'

# Aliases
alias p='sudo pacman'
alias pq='sudo pacman -Qdtq'
alias pr='sudo pacman -Rns $(pacman -Qdtq)'
alias pc='sudo paccache -r -u -k 0 && sudo paccache -r'
alias sv='sudo vim'
alias ll='ls -lah --color=auto'
alias ls='ls -hN --color=auto --group-directories-first'
alias lsa='ls -a'
alias claude=''
alias claude-nono='nono run --profile claude --allow-cwd -- claude'

# Activate pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/tobias/.lmstudio/bin"
# End of LM Studio CLI section

