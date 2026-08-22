set_fzf_theme() {
    if [[ $THEME == "light" ]]; then
        local color00='#fbf1c7'
        local color01='#ebdbb2'
        local color02='#d5c4a1'
        local color03='#bdae93'
        local color04='#665c54'
        local color05='#504945'
        local color06='#3c3836'
        local color07='#282828'
        local color08='#9d0006'
        local color09='#af3a03'
        local color0A='#b57614'
        local color0B='#79740e'
        local color0C='#427b58'
        local color0D='#076678'
        local color0E='#8f3f71'
        local color0F='#d65d0e'
    else
        local color00='#282828'
        local color01='#3c3836'
        local color02='#504945'
        local color03='#665c54'
        local color04='#bdae93'
        local color05='#d5c4a1'
        local color06='#ebdbb2'
        local color07='#fbf1c7'
        local color08='#fb4934'
        local color09='#fe8019'
        local color0A='#fabd2f'
        local color0B='#b8bb26'
        local color0C='#8ec07c'
        local color0D='#83a598'
        local color0E='#d3869b'
        local color0F='#d65d0e'
    fi
    export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS --color=bg+:$color01,bg:$color00,spinner:$color0C,hl:$color0D,fg:$color04,header:$color0D,info:$color0A,pointer:$color0C,marker:$color0C,fg+:$color06,prompt:$color0A,hl+:$color0D"
}
set_tmuxline_theme() {
    if [[ -v TMUX ]]; then
        tmux source-file ~/.tmux/tmuxline/$THEME.tmuxline
    fi
}
set_ipython_theme() {
    alias ipython="ipython --TerminalInteractiveShell.highlighting_style=gruvbox-$THEME"
}
set_bat_theme() {
    export BAT_THEME=gruvbox-$THEME
}

set_theme() {
    set_tmuxline_theme
    set_ipython_theme
    set_bat_theme
    set_fzf_theme
}

dark() {
    export THEME=dark
    set_theme
}
light() {
    export THEME=light
    set_theme
}

setdark() {
    echo export THEME=dark > ~/.theme
    dark
}
setlight() {
    echo export THEME=light > ~/.theme
    light
}

if [[ (( $+commands[defaults] )) && ! -v THEME ]]; then
    if defaults read -g AppleInterfaceStyle &> /dev/null ; then
        export THEME=dark
    else
        export THEME=light
    fi
elif [[ $TERM_PROGRAM == "vscode" || ! -v THEME && ! -v LC_THEME ]]; then
    if [[ -f ~/.theme ]]; then
        source ~/.theme
    else
        export THEME=dark
    fi
elif [[ -v LC_THEME && ! -v THEME ]]; then
    export THEME=$LC_THEME
fi
export LC_THEME=$THEME
set_theme
