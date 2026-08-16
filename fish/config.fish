# ~/.config/fish/config.fish
# Fish shell config siap pakai harian — pakai eza, fzf, zoxide, starship
# =============================================================

# --- General behavior ---------------------------------------
if status is-interactive
    set fish_greeting ""   # matiin greeting bawaan fish
end

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PAGER less
set -gx LANG en_US.UTF-8

# Tambah path lokal umum (bin user, cargo, go, custom apps)
fish_add_path -m ~/.local/bin
fish_add_path -m ~/.cargo/bin
fish_add_path -m ~/go/bin

# =============================================================
# EZA — pengganti ls
# =============================================================
if type -q eza
    set -gx EZA_ICON_SPACING 2

    alias l    'eza --icons --group-directories-first'
    alias ll    'eza -lh --icons --group-directories-first --git'
    alias la    'eza -lha --icons --group-directories-first --git'
    alias lt    'eza --tree --level=2 --icons --group-directories-first'
    alias lta   'eza --tree --level=2 -a --icons --group-directories-first'
    alias l.    'eza -a --icons -d .*'          # cuma hidden files
    alias lsize 'eza -lh --icons --sort=size --group-directories-first'
    alias ltime 'eza -lh --icons --sort=modified --group-directories-first'
else
    echo "fish: 'eza' belum terinstall — jalanin: sudo pacman -S eza (atau paket manager kamu)"
    alias ll 'ls -lh --color=auto'
    alias la 'ls -lha --color=auto'
end

# =============================================================
# Alias umum sehari-hari
# =============================================================
alias c      'clear'
alias q      'exit'
alias ..     'cd ..'
alias ...    'cd ../..'
alias ....   'cd ../../..'
alias cat    'bat --paging=never'       # fallback ke bat kalau ada, hapus baris ini kalau cuma mau cat biasa
alias grep   'grep --color=auto'
alias mkdir  'mkdir -p'
alias df     'df -h'
alias du     'du -h'
alias free   'free -h'
alias reload 'source ~/.config/fish/config.fish'
alias vim    'nvim'
alias vi     'nvim'

# Git shortcuts
alias g      'git'
alias gs     'git status -sb'
alias ga     'git add'
alias gaa    'git add -A'
alias gc     'git commit -m'
alias gca    'git commit -am'
alias gp     'git push'
alias gpl    'git pull'
alias gco    'git checkout'
alias gb     'git branch'
alias gd     'git diff'
alias glog   'git log --oneline --graph --decorate --all'

# Hyprland / config editing shortcut (opsional, sesuain path kamu)
alias hyprconf  'nvim ~/.config/hypr/hyprland.conf'
alias fishconf  'nvim ~/.config/fish/config.fish'
alias qsconf    'nvim ~/.config/quickshell'

# =============================================================
# fzf integration (kalau terinstall)
# =============================================================
if type -q fzf
    fzf --fish | source
    set -gx FZF_DEFAULT_OPTS '--height=40% --layout=reverse --border --color=bg+:#292e42,bg:#1a1b26,fg:#c0caf5,hl:#7aa2f7,fg+:#c0caf5,hl+:#7dcfff,info:#7aa2f7,border:#3b4261,prompt:#7aa2f7,pointer:#f7768e,marker:#9ece6a,spinner:#bb9af7,header:#565f89'
    if type -q fd
        set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
        set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
    end
end

# =============================================================
# zoxide (cd yang lebih pintar, ganti/tambah cd biasa)
# =============================================================
if type -q zoxide
    zoxide init fish | source
    alias cd 'z'
end

# =============================================================
# starship prompt (opsional tapi direkomendasikan, cocok sama tema Tokyo Night kamu)
# =============================================================
if type -q starship
    starship init fish | source
end

# =============================================================
# Abbreviations (expand pas ditekan spasi, beda sama alias biasa)
# =============================================================
abbr --add ..2   'cd ../..'
abbr --add ..3   'cd ../../..'
abbr --add gcm   'git commit -m'
abbr --add gst   'git status'
abbr --add pac   'sudo pacman -S'
abbr --add pacr  'sudo pacman -Rns'
abbr --add pacu  'sudo pacman -Syu'
abbr --add yr    'yarn'
abbr --add nrd   'npm run dev'
abbr --add cn    'cargo new'
abbr --add cg    'cargo'
abbr --add cgr   'cargo run'
abbr --add cgb   'cargo build --release'

# =============================================================
# Keybindings tambahan
# =============================================================
bind \cf 'commandline -i (fzf)'    # ctrl+f: fuzzy insert nama file ke command line
