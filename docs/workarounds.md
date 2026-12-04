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

## Machine-local changes (permanent, keep)

- `/etc/dnf/dnf.conf`: `max_parallel_downloads=10`, `keepcache=True`
- Intel VA-API video decode: `sudo dnf install libva-intel-media-driver`
  (Fedora 45 name — the old `intel-media-driver` no longer exists in the
  repos; without it Chrome logs `vaInitialize failed` and decodes video on
  the CPU)
