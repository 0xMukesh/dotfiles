if status is-interactive
    if not set -q SSH_AUTH_SOCK
        eval (ssh-agent -c)
    end
end

set -gx QT_QPA_PLATFORMTHEME gtk3

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

alias zed="zeditor"
