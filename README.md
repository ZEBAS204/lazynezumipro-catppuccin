# Catppuccin for Lazy Nezumi Pro

Unofficial [Catppuccin](https://catppuccin.com) themes for [Lazy Nezumi Pro](https://lazynezumi.com): four flavors, three styles each.

<p align="center">
  <img src="docs/screenshots/real-lnp-macchiato.png" alt="Macchiato Flat running in Lazy Nezumi Pro"><br>
  <em>Macchiato (Flat) running in Lazy Nezumi Pro</em>
</p>

<p align="center">
  <img src="docs/screenshots/themes.gif" width="365" alt="All twelve themes, one after another"><br>
  <em>All twelve themes (mock-up previews)</em>
</p>

## Requirements

- **Lazy Nezumi Pro 23.10.19.1942 or newer.** Older versions may not support custom stylesheets the way these themes use them.

## Installation

1. Download this repository (**Code → Download ZIP**) and extract it. You can also [click here to download it automatically](https://github.com/ZEBAS204/lazynezumipro-catppuccin/archive/refs/heads/master.zip).
2. Press <kbd>Win</kbd>+<kbd>R</kbd>, paste the following path and press <kbd>Enter</kbd>:
   ```
   %LOCALAPPDATA%\Lazy Nezumi Pro\themes
   ```
3. Copy the folders you want from `themes/` into that folder. **Do not rename them**: the stylesheets load their images by folder name.
4. Restart Lazy Nezumi Pro.
5. Pick a theme from **Settings → Theme**.

Alternatively, run `AccentPicker.cmd` from the extracted folder and let it install all themes.

To uninstall, switch to another theme inside Lazy Nezumi Pro and then delete the folders.

## Styles

| Style | Folder suffix | Look |
|---|---|---|
| **Flat** | none | Solid colors and soft borders |
| **Contrast** | `Contrast` | Keeps the depth of the classic theme: gradients, dark borders and dark fields. Latte is a light adaptation |
| **Mix** | `Mix` | Contrast, with the colored sliders from Flat |

## Previews

> These previews are rendered in a Qt mock-up of the main window, not captured from Lazy Nezumi Pro, so spacing and some widgets differ. The toolbar is not shown.

### Flat

| Mocha | Macchiato | Frappé | Latte |
|---|---|---|---|
| <img src="docs/screenshots/CatppuccinMocha.png" width="220" alt="Mocha Flat"> | <img src="docs/screenshots/CatppuccinMacchiato.png" width="220" alt="Macchiato Flat"> | <img src="docs/screenshots/CatppuccinFrappe.png" width="220" alt="Frappe Flat"> | <img src="docs/screenshots/CatppuccinLatte.png" width="220" alt="Latte Flat"> |
| `CatppuccinMocha` | `CatppuccinMacchiato` | `CatppuccinFrappe` | `CatppuccinLatte` |

### Contrast

| Mocha | Macchiato | Frappé | Latte |
|---|---|---|---|
| <img src="docs/screenshots/CatppuccinMochaContrast.png" width="220" alt="Mocha Contrast"> | <img src="docs/screenshots/CatppuccinMacchiatoContrast.png" width="220" alt="Macchiato Contrast"> | <img src="docs/screenshots/CatppuccinFrappeContrast.png" width="220" alt="Frappe Contrast"> | <img src="docs/screenshots/CatppuccinLatteContrast.png" width="220" alt="Latte Contrast"> |
| `CatppuccinMochaContrast` | `CatppuccinMacchiatoContrast` | `CatppuccinFrappeContrast` | `CatppuccinLatteContrast` |

### Mix

| Mocha | Macchiato | Frappé | Latte |
|---|---|---|---|
| <img src="docs/screenshots/CatppuccinMochaMix.png" width="220" alt="Mocha Mix"> | <img src="docs/screenshots/CatppuccinMacchiatoMix.png" width="220" alt="Macchiato Mix"> | <img src="docs/screenshots/CatppuccinFrappeMix.png" width="220" alt="Frappe Mix"> | <img src="docs/screenshots/CatppuccinLatteMix.png" width="220" alt="Latte Mix"> |
| `CatppuccinMochaMix` | `CatppuccinMacchiatoMix` | `CatppuccinFrappeMix` | `CatppuccinLatteMix` |

## Changing the accent color

### Accent picker (easiest)

<p align="center">
  <img src="docs/screenshots/accent-picker.png" width="402" alt="Accent picker window with fourteen color buttons, a progress bar, Reset to mauve and Exit">
</p>

1. Install at least one theme and select it in Lazy Nezumi Pro.
2. Double-click **`AccentPicker.cmd`**.
3. Click a color. A progress bar shows the change being applied, which may take a bit. **Reset to mauve** restores the original files and **Exit** closes the window.

It recolors every installed `Catppuccin*` theme (all flavors and styles). If the icons or anything else does not change right away, restart Lazy Nezumi Pro. If no theme is installed and the `themes` folder is next to the script, it offers to install them.

Windows may warn you about a downloaded script (**More info → Run anyway**). It is a plain text file, so you can open it in Notepad and read it first. It only writes inside `%LOCALAPPDATA%\Lazy Nezumi Pro\themes`, keeping the original stylesheets as `.qss.orig` files.

<p align="center">
  <img src="docs/screenshots/frappe-accents.gif" width="365" alt="Frappé Flat cycling through the fourteen accent colors"><br>
</p>

### Manually by hand

While a theme is active, Lazy Nezumi Pro reloads its `.qss` files when you save them. In the **Flat** style, change `@accent@ = @mauve@` in both `.qss` files (the tooltip colors and PNG icons stay Mauve). **Contrast** and **Mix** have colors written directly in the stylesheets, so use the picker.

## Testing status and known limitations

- Macchiato Flat has been tried in Lazy Nezumi Pro (main window and menus). The other flavors and styles have so far only been previewed in the mock-up. Bug reports are welcome.
- Graph plot areas appear to be drawn by the application and do not follow the theme.
- The title bar is drawn by Windows.

## Aknowledgments

- [Catppuccin](https://github.com/catppuccin/palette) 1.8.0 (MIT, see [NOTICE.md](NOTICE.md)).
- [lazy-nezumi-light](https://github.com/YellowAfterlife/lazy-nezumi-light) by YellowAfterlife, used as a reference.
- Stylesheet structure and icons are adapted from the Classic themes that ship with Lazy Nezumi Pro.
