if status is-interactive
    # Commands to run in interactive sessions can go here
end

# ssh-agent
if not set -q SSH_AGENT_PID
    eval (ssh-agent -c)
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# path
fish_add_path -a ~/.local/bin
fish_add_path -a ~/go/bin
fish_add_path -a ~/.fly/bin
fish_add_path -a ~/.local/share/solana/install/active_release/bin
fish_add_path -a ~/.pulumi/bin

# pnpm
set -gx PNPM_HOME "/home/mukesh/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

export PATH="$PATH:/home/mukesh/.risc0/bin"
