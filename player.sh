#!/usr/bin/env bash
#Variavies
PLAYLIST="playlist.txt"

#Verificação de arquivo
if [ ! -f "$PLAYLIST" ]; then
echo "[ERRO] Arquivo "$PLAYLIST" faltando!"
exit 1
fi

#Pegando URL
URL="$(cat "$PLAYLIST")"

#Musica
MUSICA="$(yt-dlp --flat-playlist --print "%(playlist_index)s	%(title)s" "$URL" 2>/dev/null)"

#IFS
IFS=$'\n\t'

#Interface
while true; do
SELECAO=$(dialog --stdout --menu "Escolha uma musica!" 0 0 0  $MUSICA)

if [ -z "$SELECAO" ]; then
echo "Saindo..."
exit 1
fi

#Verificando Musica escolhida
POSICAO=$(echo "$SELECAO" | cut -f1)
TITULO=$(echo "$SELECAO" | cut -f2)
MPV=$((POSICAO - 1))

mpv --no-video \
--playlist-start="$MPV" \
--ytdl-raw-options=cookies-from-browser=chromium \
--term-status-msg="Acompanhando: \${playback-time} / \${duration} - $TITULO" \
"$URL" 2>/dev/null | dialog --programbox "Tocando agora..." 20 70
done




