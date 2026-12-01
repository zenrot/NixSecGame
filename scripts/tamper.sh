#!/usr/bin/env bash
set -eu

file=${2:-"${XDG_DATA_HOME:-$HOME/.local/share}/gameguard/games/beneath-a-steel-sky/files/sky.dnr"}
mark=GAMEGUARD-TAMPER

case ${1:-} in
  add)
    printf %s "$mark" >> "$file"
    echo "Добавлено ${#mark} байт в $file"
    ;;
  clean)
    while cmp -s <(tail -c ${#mark} "$file") <(printf %s "$mark"); do
      truncate -s -${#mark} "$file"
    done
    echo "Файл $file очищен"
    ;;
  *)
    echo "Использование: $0 add|clean [файл]" >&2
    exit 2
    ;;
esac
