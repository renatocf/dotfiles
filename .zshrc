################################################################################
#                                    THEME                                     #
################################################################################

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

################################################################################
#                                    CONFIG                                    #
################################################################################

# Lines configured by zsh-newuser-install
# ---------------------------------------

HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000

unsetopt beep
bindkey -e

################################################################################
#                                  OH-MY-ZSH                                   #
################################################################################

export ZSH=/usr/share/oh-my-zsh/

# Theme
# ZSH_THEME="robyrussel"

plugins=(
  # Versioning
  git
  pre-commit
  # Tools
  docker
  docker-compose
  postgres
  man
  # Programming Languages
  node
  python
  # Package Managers
  mvn
  npm
  conda
  pip
  uv
  # Linters
  ruff
  # Environment Variables
  dotenv
  pyenv
  conda-env
  pipenv
  uv-env
  # History / Suggestions
  history-substring-search
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

################################################################################
#                                 KEY BINDING                                  #
################################################################################

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

source /usr/share/fzf/key-bindings.zsh

################################################################################
#                                    THEME                                     #
################################################################################

# Theme: Powerlevel10k
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

################################################################################
#                                  GPG AGENT                                   #
################################################################################

# Start or re-use a gpg-agent.
#
gpgconf --launch gpg-agent

# Ensure that GPG Agent is used as the SSH agent
# See: https://gist.github.com/mcattarinussi/834fc4b641ff4572018d0c665e5a94d3?permalink_comment_id=4159058#gistcomment-4159058
#
export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)

# Ensure GPG agent knows where the TTY is
# See: https://stackoverflow.com/a/44250739
# See: https://gist.github.com/mcattarinussi/834fc4b641ff4572018d0c665e5a94d3?permalink_comment_id=4266495#gistcomment-4266495
#
export GPG_TTY=$(tty)
gpg-connect-agent updatestartuptty /bye > /dev/null
