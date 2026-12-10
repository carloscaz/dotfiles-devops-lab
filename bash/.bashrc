# ~/.bashrc: configuración interactiva para entorno DevOps
case $- in
    *i*) ;;
      *) return;;
esac

export GPG_TTY=$(tty)
export EDITOR=vim
export VISUAL=vim

HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend
shopt -s checkwinsize

# Prompt limpio con usuario, host y directorio actual
PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi
