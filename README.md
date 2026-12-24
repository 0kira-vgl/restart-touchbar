# restart-touchbar

Is your MacBook's Touch Bar stuck, with the brightness, volume and app buttons gone? This keyboard shortcut brings them back without rebooting.

**Shortcut: `⌃ Control` + `⌥ Option` + `⌘ Command` + `T`**

**Before**

![Stuck Touch Bar showing only the emoji and suggestions buttons](assets/antes.png)

**After**

![Touch Bar restored, with brightness, volume and apps buttons](assets/depois.png)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/0kira-vgl/restart-touchbar/main/install.sh | sh
```

To read it before running, see [install.sh](install.sh). It doesn't use `sudo`.

## What gets installed

| File | Purpose |
| --- | --- |
| `~/.local/bin/restart-touchbar` | Restarts `ControlStrip` |
| `~/Library/Services/Reiniciar Touch Bar.workflow` | Quick Action bound to the shortcut |

The Quick Action is named "Reiniciar Touch Bar" ("Restart Touch Bar" in Portuguese). If the Claude Buddy app is running, the script also reopens it.

## Troubleshooting

- **The shortcut does nothing:** quit and reopen the app in focus. Then check that "Reiniciar Touch Bar" is enabled in *System Settings → Keyboard → Keyboard Shortcuts → Services*. You can also change the keys there.
- **Test without the shortcut:** run `~/.local/bin/restart-touchbar`.
- **The Touch Bar is still stuck:** restart its main process (asks for your password):

  ```bash
  sudo pkill TouchBarServer
  ```

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/0kira-vgl/restart-touchbar/main/uninstall.sh | sh
```

## Tested on

macOS 26.5.2, on a MacBook with Touch Bar. Other versions haven't been tested.
