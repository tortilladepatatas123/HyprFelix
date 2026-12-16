#!/usr/bin/env bash

text=$(playerctl metadata --format "{{ title }}  •  {{ artist }}" 2>/dev/null)
if [ -z "$text" ]; then
    printf '{"text": "No se está reproduciendo nada", "tooltip": "Sin reproducción activa"}\n'
    exit 0
fi

escape_json() {
    python3 -c "import json, sys; print(json.dumps(sys.argv[1])[1:-1])" "$1"
}

# Escapamos caracteres XML para Pango y reducimos ligeramente el tamaño del japonés
text_pango=$(printf '%s' "$text" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' | perl -CS -pe "s/([\p{Hiragana}\p{Katakana}\p{Han}]+)/<span size='94%' rise='300'>\$1<\/span>/g")

text_esc=$(escape_json "$text_pango")
tooltip=$(escape_json "$text")

mpv_sock=$(ls -t /tmp/node-mpv-*.sock 2>/dev/null | head -n 1)

if [ -S "$mpv_sock" ]; then
    audio_info=$(python3 - "$mpv_sock" << "PY"
import socket, json, sys

sock_path = sys.argv[1]

def get_prop(sock, prop):
    sock.sendall((json.dumps({"command": ["get_property", prop]}) + "\n").encode())
    data = b""
    while not data.endswith(b"\n"):
        chunk = sock.recv(4096)
        if not chunk:
            break
        data += chunk
    for line in data.decode().splitlines():
        res = json.loads(line)
        if "data" in res:
            return res["data"]
    return None

try:
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(0.2)
    s.connect(sock_path)
    
    codec = get_prop(s, "audio-codec-name")
    rate = get_prop(s, "audio-params/samplerate")
    bitrate = get_prop(s, "audio-bitrate")
    fmt = get_prop(s, "audio-params/format")
    s.close()

    parts = []
    if codec:
        parts.append(str(codec).upper())
    if bitrate:
        parts.append(f"{int(round(bitrate / 1000))} kbps")
    if rate:
        khz = rate / 1000
        parts.append(f"{khz:g} kHz")
    if fmt:
        bits_map = {
            "u8": "8 bit",
            "s16": "16 bit",
            "s16p": "16 bit",
            "s24": "24 bit",
            "s24p": "24 bit",
            "s32": "24 bit",
            "s32p": "24 bit",
            "flt": "32 bits",
            "fltp": "24 bit" if str(codec).lower() == "flac" else "32 bits"
        }
        parts.append(bits_map.get(fmt, fmt))

    if parts:
        print("  •  ".join(parts))
except Exception:
    pass
PY
)
    if [ -n "$audio_info" ]; then
        tooltip=$(escape_json "$audio_info")
    fi
fi

printf '{"text": "%s", "tooltip": "%s"}\n' "$text_esc" "$tooltip"
