#!/usr/bin/env bash

script_dir="$(
	cd "$( dirname "${BASH_SOURCE[0]}" )" > /dev/null 2>&1 && pwd
)"

win_title='λ DEV λ'

##
# If passed, let's set the custom window title.
#
if [[ -n "$1" ]]; then
	win_title="$1"
fi

if [[ -n "$2" ]]; then
	work_dir="$2"
fi

win_id_devhowto=$(kitty @ launch \
      --cwd "$HOME/source/devhowto.gitlab.io" \
      --title "$win_title" \
      --type tab \
      --tab-title DEVHOWTO)

sleep 0.3s
kitty @ send-text -m "id:$win_id_devhowto" 'git status . \n'

win_id_devhowto_top_right=$(kitty @ launch \
      --cwd "$HOME/source/devhowto.gitlab.io" \
      --title "$win_title")

sleep 0.3s
kitty @ send-text -m "id:$win_id_devhowto_top_right" ./watch.sh

win_id_devhowto_bottom_right=$(kitty @ launch \
       --cwd "$HOME/source/devhowto.gitlab.io" \
       --location hsplit \
       --title "$win_title")

sleep 0.3s
kitty @ send-text \
      -m "id:$win_id_devhowto_bottom_right" \
      '( cd build && python3 -m http.server -b 127.0.0.1 3003 )'

win_id_devsrc=$(kitty @ launch \
      --cwd "~/source/devsrc" \
      --type=tab \
      --tab-title=DEVSRC)

sleep 0.3s
kitty @ send-text -m "id:$win_id_devsrc" 'git status . \n'

win_id_dotfiles=$(kitty @ launch \
      --cwd "~/source/dotfiles" \
      --type=tab \
      --tab-title=DOTFILES)

sleep 0.3s
kitty @ send-text -m "id:$win_id_dotfiles" 'git status . \n'

sleep 0.3s
kitty @ close-tab -m "index:0"