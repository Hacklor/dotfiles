export LC_CTYPE=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Setting the editor of choice
export EDITOR='vim'
export GIT_EDITOR='vim'
export VISUAL=$EDITOR

# Paths
export PATH="/usr/local/bin:/opt/local/bin:$PATH"
export PATH="$PATH:$HOME.local/bin"

if [[ -d "/usr/local/sbin" ]]; then
  export PATH=$PATH:/usr/local/sbin
fi
export PATH=$PATH:$HOME/.dotfiles/bin

# Load Node.js bin:
export PATH="/usr/local/share/npm/bin:$PATH"

# Load Nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Load Yarn
export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"



# initialise completions with ZSH's compinit
# autoload -Uz compinit
# compinit

# Load ASDF
# . $HOME/.asdf/asdf.sh
# . $HOME/.asdf/completions/asdf.bash
#
# ASDF completions
# append completions to fpath
# fpath=(${ASDF_DIR}/completions $fpath)
export PATH="$HOME/.asdf/shims:$PATH"

# Link to personal wiki
alias wiki='vim ~/Dropbox/Shared/Wiki/'

# General aliases
alias fucking='sudo'
alias la='ls -alh'
alias grep='grep --colour=always'
alias reload='source ~/.dotfiles/config/global.sh'
# eval $(thefuck --alias) # Creates 'fuck' command, depends on thefuck
# alias kut=fuck

# Moving to directories
alias p='cd ~/Projects'
alias projects='cd ~/Projects'
alias dot='vim ~/.dotfiles'
alias dotfiles='cd ~/.dotfiles'

# Git
alias groot='cd $(git rev-parse --show-toplevel)' # Go to the root directory of the git project
alias gclean='git branch --merged | grep -v master | grep -v "^\*" | cut -d " " -f3 | xargs git branch -d'
alias gst='git status'
alias gca='git commit -av'
alias gaa='git add --all'
alias gap='git add -p'
alias gd='git diff'
alias gdc='git diff --cached'
alias grh='git reset --hard'
alias gb='git branch'
alias gba='git branch -a'
alias gbD='git branch -D'
alias gp='git push'
alias gpu='git push --set-upstream'
alias gs='git stash'
alias gsp='git stash pop'
alias gf='git fetch'
alias grp='git remote prune'
alias gh='open $(github-url)'
alias ghpr='open $(github-url)/pulls'

# Mvn
alias mci='mvn clean install'

# GoLang
alias got='export GOPATH=`pwd`;export GO_CONFIG=$GOPATH/config/test.conf; go test'

# Yarn
alias yb='yarn build'
alias ysa="yarn start:all"

alias yt='yarn test'
alias ytw='yarn test --watch'

alias yl='yarn lint'
alias ysf='yarn standard --fix'

# NPM
alias ntu='npm run test:unit'
alias nte='npm run test:e2e'
alias ni='npm install'

# Automatically add all ssh keys to ssh agent
function sshkeys() {
  find ~/.ssh/keys -not -name '*.pub' -type f | xargs ssh-add
}

# unstage and by making it a function it will autocomplete files
unstage() {
  git reset HEAD -- $*
  echo
  git status
}

function github-init () {
  git config branch.$(git-branch-name).remote origin
  git config branch.$(git-branch-name).merge refs/heads/$(git-branch-name)
}

function github-url () {
  git config remote.origin.url | sed -En 's/git(@|:\/\/)github.com(:|\/)(.+)\/(.+).git/https:\/\/github.com\/\3\/\4/p'
}

# grep for a process
function psg {
  FIRST=`echo $1 | sed -e 's/^\(.\).*/\1/'`
  REST=`echo $1 | sed -e 's/^.\(.*\)/\1/'`
  ps aux | grep "[$FIRST]$REST"
}
