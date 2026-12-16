#!/usr/bin/env python3
import html
import json
import subprocess
import time

MAX_LEN = 32  # 32 caracteres + icono y espacios = tus 35 originales

def fade_text(text, max_len):
    if len(text) <= max_len:
        return html.escape(text)

    # Mantiene el inicio nítido y desvanece las últimas 9 letras
    fade_len = 9
    visible = html.escape(text[:max_len - fade_len])
    fading_part = text[max_len - fade_len:max_len]
    alphas = ["90%", "78%", "65%", "52%", "40%", "28%", "18%", "9%", "3%"]

    faded_spans = ""
    for char, alpha in zip(fading_part, alphas):
        faded_spans += f'<span alpha="{alpha}">{html.escape(char)}</span>'

    return visible + faded_spans

def get_info():
    try:
        status = subprocess.check_output(["playerctl", "status"], stderr=subprocess.DEVNULL).decode().strip()
        artist = subprocess.check_output(["playerctl", "metadata", "artist"], stderr=subprocess.DEVNULL).decode().strip()
        title = subprocess.check_output(["playerctl", "metadata", "title"], stderr=subprocess.DEVNULL).decode().strip()
        player = subprocess.check_output(["playerctl", "metadata", "--format", "{{playerName}}"], stderr=subprocess.DEVNULL).decode().strip()
        return status, artist, title, player
    except Exception:
        return "Stopped", "", "", ""

while True:
    status, artist, title, player = get_info()
    if not title or status == "Stopped":
        print(json.dumps({"text": ""}), flush=True)
    else:
        full = f"{title}  •  {artist}" if artist else title
        icon = "" if status == "Paused" else ""
        print(json.dumps({
            "text": f"{icon}  {fade_text(full, MAX_LEN)}",
            "tooltip": f"{status} {full} from {player}",
            "class": status.lower()
        }), flush=True)
    time.sleep(1)

