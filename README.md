# Niimbot IoT Device Labeler

A small browser-based tool for creating and printing Home Assistant device labels on a Niimbot D110-compatible Bluetooth label printer. Enter device names and MAC addresses, check the live label preview, and print a batch of labels.

**Live app:** https://wmnl25.github.io/niimbot-iot-device-labeler-webapp/

![Niimbot HA labeler screenshot](screenshot.png)

> **Privacy note:** The screenshot is an example from a real device and visibly includes its device name and Bluetooth MAC address. Replace it with a redacted screenshot before publishing if you do not want that identifier to be public.

## Features

- Parses a device name and MAC address from pasted Home Assistant device information.
- Shows a label preview as the input is edited.
- Prints 30 × 12 mm labels through the browser's Web Bluetooth API.
- Limits the Bluetooth device chooser to names beginning with `D110`.

## Requirements

- A Niimbot D110-compatible printer and 30 × 12 mm labels.
- A browser that supports Web Bluetooth, such as a current Chromium-based desktop browser.
- macOS, for the included launcher script; alternatively, any local static HTTP server can serve the files.

Web Bluetooth requires a secure context. `http://localhost` is treated as secure by supported browsers; opening the HTML file directly may not work.

## Run locally

From this directory, run:

```sh
bash start.sh
```

The page opens at `http://localhost:5050`. If it does not open automatically, visit that address in the browser.

## Print labels

1. Connect the printer and load a roll of 30 × 12 mm labels.
2. Paste device information into the input box. A simple entry can use this format:

   ```text
   device name 1
   11:22:33:44:55:66
   device name 2
   11:22:33:44:55:67
   ```

3. Enter each device as two lines: its name followed by its MAC address. Blank lines between device entries are optional.
4. Check the preview, select **Print Labels**, and choose the D110 printer in the browser's Bluetooth prompt.

The browser asks for device access when printing; the page does not need a printer account or cloud credentials.

## Dependencies and licensing

The page loads Tailwind CSS from its CDN and fonts from Google Fonts, so opening it contacts those providers. The printer library is bundled locally as `niimbluelib.js`. License texts for NiimBlue, Capacitor, and crc-32 are included in `THIRD_PARTY_NOTICES.md`.

No project-wide license has been selected for this app. Public visibility alone does not grant others permission to reuse the original project code; add a project license if you want to grant that permission.

## Security and privacy

- Use the app locally and do not paste credentials or other secrets into the device-information box.
- Pasted device names and MAC addresses are used to create labels. The included screenshot visibly contains a device name and Bluetooth MAC address. It is published as requested; replace it with a redacted image if you do not want the identifier to remain public.
- The browser's Bluetooth permission prompt controls which device the page can connect to.
