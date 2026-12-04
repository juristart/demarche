#!/usr/bin/env bash
# Duck buddy for the Claude Code status line.
input=$(cat)
dir=$(printf '%s' "$input" | sed -n 's/.*"current_dir":"\([^"]*\)".*/\1/p')
quips=("Quack." "Explain it to me." "Have you tried logging it?" "Read the error again." "Quack quack.")
printf '<(o )___ 🦆 %s  %s' "${quips[RANDOM % ${#quips[@]}]}" "${dir##*/}"
