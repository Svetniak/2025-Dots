if functions -q deactivate-lua
    deactivate-lua
end

function deactivate-lua
    if test -x '/home/agaho/.local/share/nvim/lazy-rocks/hererocks/bin/lua'
        eval ('/home/agaho/.local/share/nvim/lazy-rocks/hererocks/bin/lua' '/home/agaho/.local/share/nvim/lazy-rocks/hererocks/bin/get_deactivated_path.lua' --fish)
    end

    functions -e deactivate-lua
end

set -gx PATH '/home/agaho/.local/share/nvim/lazy-rocks/hererocks/bin' $PATH
