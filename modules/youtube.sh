#!/bin/bash
# Búsqueda y reproducción de YouTube con fzf y VLC
CYA='\033[0;36m'; VER='\033[0;32m'; NC='\033[0m'

buscar() {
    local q="$*"
    [ -z "$q" ] && { echo -ne "${VER}🔍 Buscar: ${NC}"; read -r q; }
    [ -z "$q" ] && exit 0
    echo -e "${CYA}>>> Buscando: ${q}${NC}"
    rm -f /tmp/yt_urls.txt /tmp/yt_list.txt
    yt-dlp "ytsearch10:${q}" --flat-playlist --print "%(title)s | %(channel)s | %(duration)s | %(webpage_url)s" --no-warnings 2>/dev/null | \
    awk -F ' \| ' '{if($3==""||$3=="0") d="[LIVE]"; else {s=int($3); d=sprintf("[%d:%02d]",s/60,s%60)}; printf "%-55s %-22s %-8s\n", substr($1,1,53), substr($2,1,20), d; print "__URL__"$4 >> "/tmp/yt_urls.txt"}' | tee /tmp/yt_list.txt
    local s=$(grep -v '__URL__' /tmp/yt_list.txt | fzf --height=50% --layout=reverse --border=rounded --prompt='▶ ')
    [ -z "$s" ] && { echo "Cancelado."; return; }
    local n=$(grep -nF "$s" /tmp/yt_list.txt | head -1 | cut -d: -f1)
    local url=$(sed -n "${n}p" /tmp/yt_urls.txt | sed 's/__URL__//')
    echo -e "${VER}▶ Reproduciendo con VLC...${NC}"
    vlc --quiet --no-video-title-show "$url" 2>/dev/null &
}

audio() {
    local q="$*"
    [ -z "$q" ] && { echo -ne "${VER}🎵 Audio: ${NC}"; read -r q; }
    [ -z "$q" ] && exit 0
    rm -f /tmp/yt_urls.txt /tmp/yt_list.txt
    yt-dlp "ytsearch10:${q}" --flat-playlist --print "%(title)s | %(channel)s | %(duration)s | %(webpage_url)s" --no-warnings 2>/dev/null | \
    awk -F ' \| ' '{if($3==""||$3=="0") d="[LIVE]"; else {s=int($3); d=sprintf("[%d:%02d]",s/60,s%60)}; printf "%-55s %-22s %-8s\n", substr($1,1,53), substr($2,1,20), d; print "__URL__"$4 >> "/tmp/yt_urls.txt"}' | tee /tmp/yt_list.txt
    local s=$(grep -v '__URL__' /tmp/yt_list.txt | fzf --height=50% --layout=reverse --border=rounded --prompt='🎵 ')
    [ -z "$s" ] && { echo "Cancelado."; return; }
    local n=$(grep -nF "$s" /tmp/yt_list.txt | head -1 | cut -d: -f1)
    local url=$(sed -n "${n}p" /tmp/yt_urls.txt | sed 's/__URL__//')
    echo -e "${VER}🎵 Reproduciendo solo audio...${NC}"
    vlc --quiet --no-video --intf dummy "$url" 2>/dev/null &
}

case "${1:-}" in
    -a|--audio|audio) shift; audio "$*" ;;
    *) buscar "$*" ;;
esac
