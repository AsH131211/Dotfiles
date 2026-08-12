source /usr/share/cachyos-fish-config/cachyos-config.fish

# Disable greeting
set -U fish_greeting ""

# Pure prompt colors
set -g pure_color_prompt_on_success brred
set -g pure_color_prompt_on_error red

# Syntax highlighting - Gruvbox Dark
set -g fish_color_command 8ec07c          # aqua
set -g fish_color_keyword d3869b          # purple
set -g fish_color_param ebdbb2            # light0
set -g fish_color_option 83a598           # blue
set -g fish_color_quote b8bb26            # bright yellow-green
set -g fish_color_comment 928374          # gray
set -g fish_color_error fb4934            # bright red
set -g fish_color_operator fe8019         # orange
set -g fish_color_escape fabd2f           # yellow
set -g fish_color_autosuggestion 7c6f64   # dark gray
set -g fish_color_valid_path 8ec07c       # aqua (underlined by fish)
set -g fish_color_search_match --background=d65d0e  # orange bg for search
set -g fish_color_selection --background=504945      # bg2 for selection
set -g fish_pager_color_prefix fabd2f                # yellow
set -g fish_pager_color_completion ebdbb2            # light0
set -g fish_pager_color_description 928374           # gray
set -g fish_pager_color_progress brwhite --background=3c3836 # progress bar
set -g fish_pager_color_selected_background --background=504945

#shortcuts 
function install
    sudo pacman -S $argv
end

function remove
    sudo pacman -Rns $argv
end


function search
    pacman -Ss $argv
end

function query
    pacman -Qs $argv
end

alias vim="nvim"

function log
    vim ~/.local/share/pkglog.txt
end

alias cat="bat"
