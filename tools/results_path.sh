#!/bin/zsh
# Copyright (c) 2026 Bates LLC. All rights reserved.

vanaguide_results_dir() {
  local requested="${1:-$HOME/Downloads/vanaguide-results/guided-$(date +%Y%m%d-%H%M)}"
  local repo_root downloads_root resolved
  repo_root="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "${0:A:h}/..")" || return 2
  downloads_root="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$HOME/Downloads")" || return 2
  resolved="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$requested")" || return 2
  case "$resolved" in
    "$repo_root"|"$repo_root"/*)
      print -u2 -- "results directory must not lie inside the vanaguide repository"; return 2 ;;
    "$downloads_root"/*) print -r -- "$resolved" ;;
    *) print -u2 -- "results directory must resolve inside $HOME/Downloads"; return 2 ;;
  esac
}
