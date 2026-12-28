# SketchUp2XPlane

SketchUp extension for importing and exporting X-Plane OBJ8 models. The
extension is distributed as a standard SketchUp `.rbz` package.

## Compatibility

This release has been tested only with **SketchUp 2025**. Other SketchUp
versions may work, but they are not verified or officially supported by this
repository.

## Installation

### Recommended: install the RBZ package

1. Download the latest `SU2XPlane-*.rbz` file from the project's Releases page.
2. Open SketchUp.
3. Go to **Extensions > Extension Manager**.
4. Click **Install Extension** and select the downloaded `.rbz` file.
5. Restart SketchUp if it asks you to do so.

After installation, the extension is available from the **X-Plane** item in the
context menu and from **File > Export X-Plane Object**. The built-in guide is
available from **Help > X-Plane**.

### Install from this repository on Windows

Use this method when working with the source tree:

1. Close every running SketchUp instance.
2. Double-click [`install.cmd`](install.cmd), or run it from Command Prompt.
3. The script finds a SketchUp Plugins directory and copies `SU2XPlane.rb` and
   the `SU2XPlane` folder there.
4. Start SketchUp again.

The installer checks SketchUp versions from 2026 down to 2014, but only
SketchUp 2025 has been tested. If no installation is found, use the RBZ method
or install the files manually.

### Manual installation

If the installer cannot be used, copy these two items into the `Plugins`
directory of the required SketchUp installation:

- `SU2XPlane.rb`
- the `SU2XPlane` folder

Typical locations are:

- **Windows:** `%APPDATA%\\SketchUp\\SketchUp <year>\\SketchUp\\Plugins\\`
- **macOS:** `~/Library/Application Support/SketchUp <year>/SketchUp/Plugins/`

Create the `Plugins` directory if it does not exist. Restart SketchUp after
copying the files.

## License

SketchUp2XPlane is free software licensed under the GNU General Public License
version 2 or, at your option, any later version. See [`LICENSE.txt`](LICENSE.txt)
for the complete license text.
