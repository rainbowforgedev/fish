if status is-interactive
    # Commands to run in interactive sessions can go here

    set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"

    for dir in /opt/nvim-linux-x86_64/ ~/ ~/.local ~/.cargo \
        ~/local /usr/local /usr/local/bin /usr/bin ~/.nvm/versions/node/v26.3.0/
        test -d $dir/sbin; and fish_add_path $dir/sbin
        test -d $dir/bin; and fish_add_path $dir/bin
    end

    set fish_greeting

    functions --erase fish_command_not_found_setup

    fish_config theme choose catppuccin-mocha

    function ,, --wraps prevd --description 'alias prevd shortened'
        prevd
    end
    function ,. --wraps nextd --description 'alias nextd shortened'
        nextd
    end
    function amk --wraps ssh-add --description 'quicker ssh key adddition'
        ssh-add ~/.ssh/mainkey
    end
end

# pnpm
set -gx PNPM_HOME "/home/rf/.local/share/pnpm"
if not string match -q -- "$PNPM_HOME/bin" $PATH
    set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end
