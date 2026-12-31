alias view-pipeline='glab ci view --branch "$(git branch --show-current)"'

pipeline() {
  glab ci trace "${1:-integration}" --branch "$(git branch --show-current)"
}

alias universal-pull="git pull -r"
alias almighty-push="git pull -r && git push"

flush-dns() {
    networksetup -setdnsservers Wi-Fi 1.1.1.1 8.8.8.8
    sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder
}
