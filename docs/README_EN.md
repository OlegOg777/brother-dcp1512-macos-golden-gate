# Brother DCP-1512R printing on macOS 27 Golden Gate

This guide describes a tested workaround for restoring USB printing when the
legacy Brother driver stops jobs with `Filter failed` after upgrading to the
macOS 27 Golden Gate beta.

Tested with:

- Apple Silicon Mac;
- macOS 27 Golden Gate beta;
- Brother DCP-1512R connected over USB;
- the open-source `brlaser` CUPS driver.

> macOS 27 is currently beta software. Future Apple updates may require the
> printer to be configured again.

## Install

Open Terminal and run:

```bash
brew tap ws/brlaser
brew trust ws/brlaser
brew install --cask brlaser
```

When Terminal asks for `Password:`, enter your Mac account password and press
Return. The password is not displayed while you type.

Alternatively, clone this repository and run:

```bash
bash scripts/install-brlaser.sh
```

## Add the printer

1. Connect the Brother DCP-1512R directly to the Mac over USB.
2. Open `System Settings` -> `Printers & Scanners`.
3. Remove the existing Brother queue if it uses the legacy driver.
4. Select `Add Printer, Scanner, or Fax`.
5. Select the connected Brother device.
6. In the `Use` field, select a `brlaser` entry such as
   `Brother DCP-1510 series, brlaser`.
7. Add the printer and print a test page.

## Troubleshooting

### Untrusted tap error

```bash
brew trust ws/brlaser
brew install --cask brlaser
```

### Filter failed after installation

Remove the printer, restart the Mac and printer, then add it again. Make sure
the `Use` field explicitly contains `brlaser`.

### brlaser is missing from the driver list

```bash
brew list --cask brlaser
sudo launchctl kickstart -k system/org.cups.cupsd
```

Disconnect and reconnect the USB cable, then add the printer again.

## Uninstall

```bash
brew uninstall --cask brlaser
brew untap ws/brlaser
```

## Credits

- brlaser CUPS driver: https://github.com/pdewacht/brlaser
- macOS Homebrew package: https://github.com/ws/homebrew-brlaser

This independent project is not affiliated with Apple Inc. or Brother
Industries, Ltd.

