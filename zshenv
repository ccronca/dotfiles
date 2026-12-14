# Sourced by every zsh, including non-interactive `zsh -c` (OpenCode's shell
# tool) which never sees .zshrc: that's how running sessions survive GitLab
# token rotation instead of keeping the revoked token inherited from their
# long-lived parent. No stamp check here, the rotation script refreshes the
# cache itself; .zshrc keeps the stamp check for creds added without a
# service restart.
_cache="${XDG_RUNTIME_DIR:-/run/user/$UID}/dotfiles-secrets.env"
[[ -r $_cache ]] && source $_cache
unset _cache
