# Honkai Star Rail Guldo (StarRailLT)

Hold a keyboard key to hold **LT** on a virtual Xbox 360 controller in Honkai: Star Rail (holding LT freezes the game) for ultimate casts.

![Guldo]([https://www.tumblr.com/dbzgifs/tagged/Guldo](https://64.media.tumblr.com/tumblr_lfwsn75wl51qgfevpo1_400.gifv))

## Requirements

- [AutoHotkey v2](https://www.autohotkey.com/) (64-bit)
- [ViGEmBus driver](https://github.com/nefarius/ViGEmBus/releases) (v1.22.0)

## Usage

1. Install the ViGEmBus driver.
2. Keep `StarRailLT.ahk` and `ViGEmClient.dll` in the same folder.
3. Run `StarRailLT.ahk`. It will ask for admin rights, which it needs because Star Rail runs elevated.
4. While Star Rail is focused, hold the `` ` `` / `~` key to the left of 1 to hold LT.

To use a different key, change `HoldKey` at the top of the script (for example `"F1"` or `"XButton1"`).

The script has no tray icon. To stop it, end `AutoHotkey64.exe` in Task Manager.

## Run at startup

To start it as admin without a UAC prompt, create a Task Scheduler task:

- **General:** Run with highest privileges
- **Trigger:** At log on
- **Action:** `AutoHotkey64.exe` with the script path as the argument, and the script folder as *Start in*
- **Settings:** untick "Stop the task if it runs longer than 3 days"

## Notes

`ViGEmClient.dll` is the x64 client library from the [ViGEmClient](https://github.com/nefarius/ViGEmClient) project. ViGEm has been retired and gets no further updates, but the final release still works.
