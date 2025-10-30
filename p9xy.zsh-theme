#!/bin/zsh
#
# Oh-My-ZShell theme
# Author: {P9xy}

setopt PROMPT_SUBST
local red="%{$fg_bold[red]%}"
local green="%{$fg_bold[green]%}"
local cyan="%{$fg[cyan]%}"
local blue="%{$fg_bold[blue]%}"
local yellow="%{$fg_bold[yellow]%}"
local reset="%{$reset_color%}"
local black="%{$fg_bold[black]%}"
local magenta="%{$fg[magenta]%}"
local ITALIC=$'%{\e[3m%}' 
local SITALIC=$'%{\e[0m%}'
local IP=$(ip -br a | grep UP | awk 'NR==1 {print $3}' | cut -d'/' -f1)


PROMPT="%(?:${green}➜ :${red}➜ ) ${black}${ITALIC}%n${SITALIC}${reset}${yellow}@${reset}${magenta}%m${reset}${yellow}♣︎${reset}${black}${ITALIC}${IP}${SITALIC}${reset} %(?:${blue}${ITALIC}♩ %*${SITALIC}:${red}✘ %{%*%}) ${red}$(git_prompt_info)${reset}
${black}(${reset}${red}%2d${reset}${black})${reset} ${yellow}\$${reset}"
PROMPT+=' $(git_prompt_info)'
