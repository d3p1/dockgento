##
# @description Interactive Bash configuration for the PHP CLI image
# @author      C. M. de Picciotto <d3p1@d3p1.dev> (https://d3p1.dev/)
# @note        It is loaded by `/etc/bash.bashrc` for every user
#              (`root` and `www`), only in interactive shells
# @note        It is loaded at system level so every user gains this
#              feature
# @link        https://github.com/d3p1/dockgento
##

##
# @note Enable programmable completion (Git, Composer, apt...)
# @link https://github.com/scop/bash-completion
##
if ! shopt -oq posix && [ -r /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
fi

##
# @note Improve command history: ignore duplicates and commands
#       starting with a space, keep more entries, and append to the
#       history file instead of overwriting it when several shells
#       are open
##
HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

##
# @note Show the current Git branch in the prompt when available
# @link https://github.com/git/git/blob/master/contrib/completion/git-prompt.sh
##
if [ -r /usr/lib/git-core/git-sh-prompt ]; then
    . /usr/lib/git-core/git-sh-prompt
fi

##
# @note Set a colored prompt: `user@host:dir (branch)$`.
#       The user is shown in red for `root` and in green otherwise,
#       to make clear which user is running the commands
##
__dockgento_ps1_git() {
    if command -v __git_ps1 >/dev/null 2>&1; then
        __git_ps1 ' (%s)'
    fi
}
if [ "$(id -u)" -eq 0 ]; then
    __dockgento_ps1_user_color='\[\e[1;31m\]'
else
    __dockgento_ps1_user_color='\[\e[1;32m\]'
fi
PS1="${__dockgento_ps1_user_color}\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0;33m\]\$(__dockgento_ps1_git)\[\e[0m\]\\$ "
unset __dockgento_ps1_user_color

##
# @note Add colors and common aliases
##
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias grep='grep --color=auto'
