# ~/.config/fish/config.fish

# Run only in interactive shells
if not status is-interactive
    return # antes: `exit`
end

#1 Path y Locale
fish_add_path /opt/homebrew/bin
fish_add_path $HOME/.local/bin

set -gx LANG en_US.UTF-8
set -gx LANGUAGE en_US:en


#2 PYENV
set -gx PYENV_ROOT $HOME/.pyenv
if test -d $PYENV_ROOT/bin
    fish_add_path $PYENV_ROOT/bin
end
if type -q pyenv
    pyenv init - | source
end
# pyenv virtualenv-init - | source


#3 Editor
if not set -q SSH_CONNECTION; and type -q mvim 
    set -gx EDITOR mvim
else
    set -gx EDITOR vim
end



#4 Aliases
if test -f $HOME/.aliases.fish
    source $HOME/.aliases.fish
end


#5 Direnv (virtual env handled by poetry instead of pyenv)
if type -q direnv
    direnv hook fish | source
end
