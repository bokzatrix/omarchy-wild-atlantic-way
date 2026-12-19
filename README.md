# omarchy-wild-atlantic-way

A **light Omarchy theme** inspired by the **Wild Atlantic Way** colour palette.  It includes:

* `wild-atlantic-way-light.el` – Emacs/Omarchy theme file.
* `colors.toml` – Omarchy colour definition (light mode).
* `backgrounds/01-blackthorn.jpg` – Blackthorn blossom background image (CC‑BY‑SA 3.0).

## Installation on another machine

```bash
# Clone the repo
git clone https://github.com/bokzatrix/omarchy-wild-atlantic-way.git
# Copy the theme into your Omarchy config
cp -r omarchy-wild-atlantic-way/* ~/.config/omarchy/themes/wild-atlantic-way-light/
# Reload Omarchy or set the theme
omarchy theme set wild-atlantic-way-light
```

You can also load the Emacs theme directly:

```elisp
(add-to-list 'custom-theme-load-path "~/.config/omarchy/themes/wild-atlantic-way-light")
(load-theme 'wild-atlantic-way-light t)
```

---

*License*: The theme code is MIT‑licensed. The background image is © Tom Corser, released under CC‑BY‑SA 3.0 (see the image page for attribution).
