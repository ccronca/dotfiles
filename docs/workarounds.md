# Workarounds ledger

Machine-local changes that must be undone someday. Review this file after
each Fedora upgrade and remove entries whose trigger has fired.

## Active

### Chrome WebGL / GPU crash-loop on Wayland (Fedora 45, Dec 2026)

- **Symptom:** WebGL dead — Google Meet visual effects refuse to enable.
  Chrome's GPU process crash-loops (`Context was lost`) combining Wayland +
  Vulkan on Mesa 26.2.
- **Change:** `~/.local/share/applications/google-chrome.desktop` — user-level
  copy of Google's launcher that starts Chrome with
  `--disable-vulkan --disable-features=Vulkan,DefaultANGLEVulkan,VulkanFromANGLE`.
- **Trigger to remove:** a Chrome or Mesa update makes WebGL work without the
  flags. Test: move the file away, fully restart Chrome, check `chrome://gpu`.
- **Remove:** `rm ~/.local/share/applications/google-chrome.desktop`
- **Re-apply on a new machine:** copy `/usr/share/applications/google-chrome.desktop`
  to `~/.local/share/applications/` and add the flags to every `Exec=` line.

### gh 403 on redhat-appstudio (SAML SSO enforcement, Dec 2026)

- **Symptom:** any `gh` call touching redhat-appstudio fails with
  `Resource protected by organization SAML enforcement` (403) because the
  built-in gh OAuth login (keyring) is not SAML-authorized for the org.
  Quirk: `gh repo list redhat-appstudio` fails silently (empty output, exit 0)
  on this — test with `gh api orgs/redhat-appstudio -q .login`.
- **Change:** `gh()` wrapper in `zshrc` routes any gh command that mentions
  `redhat-appstudio` (in the args or the current repo's git remotes) through
  `GH_TOKEN=$GH_REDHAT_APPSTUDIO_PAT`, a classic PAT (scopes `repo,read:org`)
  that is SAML-authorized for the org. Everything else keeps the OAuth login.
  The PAT lives in `~/.config/creds.d/GH_REDHAT_APPSTUDIO_PAT.cred`
  (machine-local, outside this repo).
- **Trigger to remove:** the org drops SAML enforcement, or the OAuth login
  gets SAML-authorized (org allows the gh OAuth app). Test without the
  wrapper: `command gh api orgs/redhat-appstudio -q .login` — if it prints
  `redhat-appstudio`, the wrapper is obsolete.
- **Remove:** delete the `gh()` wrapper block from `zshrc`, optionally
  `rm ~/.config/creds.d/GH_REDHAT_APPSTUDIO_PAT.cred`.
- **Re-apply on a new machine:** the wrapper ships with this repo; only the
  PAT is machine-local. Create a classic PAT with `repo,read:org` at
  https://github.com/settings/tokens/new?scopes=repo,read:org&description=gh-redhat-appstudio,
  click "Configure SSO" on it and authorize redhat-appstudio, then
  `read -rs p; printf '%s' "$p" | systemd-creds encrypt --user - ~/.config/creds.d/GH_REDHAT_APPSTUDIO_PAT.cred; unset p`.

## Machine-local changes (permanent, keep)

- `/etc/dnf/dnf.conf`: `max_parallel_downloads=10`, `keepcache=True`
- Intel VA-API video decode: `sudo dnf install libva-intel-media-driver`
  (Fedora 45 name — the old `intel-media-driver` no longer exists in the
  repos; without it Chrome logs `vaInitialize failed` and decodes video on
  the CPU)
