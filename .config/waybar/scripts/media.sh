#!/bin/bash
# 极简媒体显示 - 播放/暂停时显示,停止时隐藏

status=$(playerctl status 2>/dev/null)

if [ "$status" != "Playing" ] && [ "$status" != "Paused" ]; then
  exit 0
fi

artist=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)

if [ -z "$title" ]; then
  exit 0
fi

# 播放中是 ♪,暂停是 ⏸
icon="♪"
[ "$status" = "Paused" ] && icon="⏸"

# 总长截断,避免占栏
text="$title"
[ -n "$artist" ] && text="$artist — $title"

# 限制总长 32 字符
if [ ${#text} -gt 32 ]; then
  text="${text:0:30}…"
fi

echo "$icon  $text"