;;; wild-atlantic-way-light.el --- Light Omarchy theme inspired by the Wild Atlantic Way
;; -*- lexical-binding: t -*-
;;
;; Author:  Your Name <you@example.com>
;; Version: 1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: faces, theme, omarchy, light
;; URL: https://github.com/yourname/omarchy-themes
;;
;; This file is NOT part of GNU Emacs.
;;
;;; Commentary:
;;
;; A light colour theme for Omarchy that mirrors the colour palette of the
;; Wild Atlantic Way – sea blues, sky blues, fresh greens, sandy neutrals
;; and crisp dark text.  It works with the standard Omarchy theme
;; infrastructure (the same API used by the bundled `omarchy-theme.el`).
;;
;; To use the theme:
;;
;;   1. Put this file in `~/.config/emacs/themes/` (or any directory in
;;      `custom-theme-load-path`).
;;   2. Restart Omarchy or evaluate `(load-theme 'wild-atlantic-way-light t)`.
;;   3. If you want it to be the default, add the line below to your
;;      `~/.config/emacs/init.el` (or `my-config.el`):
;;
;;        (load-theme 'wild-atlantic-way-light t)
;;
;;; Code:

(deftheme wild-atlantic-way-light
  "Light Omarchy theme based on the colour palette of the Wild Atlantic Way.")

(let ((class '((class color) (min-colors 89)))
      ;; Core neutrals
      (bg          "#FAFAFA")   ;; very light gray (background)
      (bg-alt      "#F0F0F0")   ;; slightly darker for panels, menus
      (fg          "#212121")   ;; dark gray (primary text)
      (fg-alt      "#555555")   ;; secondary text
      ;; Accent colours (Wild Atlantic Way inspiration)
      (sea-blue    "#3A7CA5")   ;; deep sea
      (sky-blue    "#8AB4F8")   ;; bright sky
      (cliff-green "#6B8E23")   ;; fresh Irish greens
      (sand        "#E8D5A1")   ;; warm sand
      (sun-yellow  "#F9C846")   ;; sunrise / sunshine
      ;; Additional UI colours
      (cursor      "#C7A7D0")   ;; orange‑red cursor for visibility
      (border      "#D0D0D0")   ;; subtle borders
      (highlight   "#E0F0FF")   ;; selected line / region background
      (error       "#D32F2F")   ;; errors
      (warning     "#F57C00")   ;; warnings
      (success     "#388E3C"))  ;;; success messages

  (custom-theme-set-faces
   'wild-atlantic-way-light

   ;; Core UI
   `(default ((,class (:background ,bg :foreground ,fg))))
   `(cursor ((,class (:background ,cursor))))
   `(fringe ((,class (:background ,bg-alt))))
   `(mode-line ((,class (:background ,bg-alt :foreground ,fg
                                     :box (:line-width -1 :style released-button)))))
   `(mode-line-inactive ((,class (:background ,bg :foreground ,fg-alt
                                            :box (:line-width -1 :style released-button)))))
   `(region ((,class (:background ,highlight))))
   `(highlight ((,class (:background ,highlight))))
   `(vertical-border ((,class (:foreground ,border))))

   ;; Text / syntax
   `(font-lock-builtin-face ((,class (:foreground ,sea-blue))))
   `(font-lock-comment-face ((,class (:foreground ,fg-alt :slant italic))))
   `(font-lock-constant-face ((,class (:foreground ,cliff-green))))
   `(font-lock-function-name-face ((,class (:foreground ,sky-blue))))
   `(font-lock-keyword-face ((,class (:foreground ,sea-blue :weight bold))))
   `(font-lock-string-face ((,class (:foreground ,sun-yellow))))
   `(font-lock-type-face ((,class (:foreground ,cliff-green))))
   `(font-lock-variable-name-face ((,class (:foreground ,sea-blue))))
   `(font-lock-warning-face ((,class (:foreground ,warning :weight bold))))

   ;; UI elements
   `(link ((,class (:foreground ,sky-blue :underline t))))
   `(warning ((,class (:foreground ,warning :weight bold))))
   `(error ((,class (:foreground ,error :weight bold))))
   `(success ((,class (:foreground ,success :weight bold))))

   ;; Minibuffer \& prompts
   `(minibuffer-prompt ((,class (:foreground ,sea-blue :weight bold))))
   `(shadow ((,class (:foreground ,fg-alt))))

   ;; Completion / popup
   `(company-tooltip ((,class (:background ,bg-alt :foreground ,fg))))
   `(company-tooltip-selection ((,class (:background ,highlight :foreground ,fg))))
   `(company-tooltip-common ((,class (:foreground ,sea-blue :weight bold))))
   `(company-scrollbar-bg ((,class (:background ,bg))))
   `(company-scrollbar-fg ((,class (:background ,border))))

   ;; Org mode
   `(org-level-1 ((,class (:foreground ,sea-blue :weight bold :height 1.2))))
   `(org-level-2 ((,class (:foreground ,cliff-green :weight bold :height 1.1))))
   `(org-level-3 ((,class (:foreground ,sky-blue :weight bold))))
   `(org-level-4 ((,class (:foreground ,sun-yellow :weight bold))))

   ;; Tab bar / line
   `(tab-bar ((,class (:background ,bg-alt :foreground ,fg))))
   `(tab-bar-tab ((,class (:background ,bg :foreground ,fg
                                      :box (:line-width -1 :style released-button)))))
   `(tab-bar-tab-inactive ((,class (:background ,bg-alt :foreground ,fg-alt
                                                :box (:line-width -1 :style released-button)))))

   ;; Dashboard / welcome screen (if you use one)
   `(dashboard-heading ((,class (:foreground ,sea-blue :weight bold :height 1.5))))
   `(dashboard-items ((,class (:foreground ,cliff-green))))

   ;; Other optional faces (you can extend as needed)
   `(line-number ((,class (:foreground ,fg-alt))))
   `(line-number-current-line ((,class (:foreground ,sea-blue :weight bold))))

   ;; Tooltip
   `(tooltip ((,class (:background ,bg :foreground ,fg :border ,border))))

   ;; Header line
   `(header-line ((,class (:background ,bg-alt :foreground ,fg
                                      :box (:line-width -1 :style released-button)))))

   ;; Search highlights
   `(isearch ((,class (:background ,sea-blue :foreground ,bg))))
   `(lazy-highlight ((,class (:background ,sky-blue :foreground ,bg))))

   ;; Diff / version control
   `(diff-added ((,class (:background "#E6F5E6" :foreground "#2E7D32"))))
   `(diff-removed ((,class (:background "#FDE0E0" :foreground "#C62828"))))
   `(diff-changed ((,class (:background "#FFF8E1" :foreground "#F9A825"))))

   ;; Completion framework (if you use `vertico`, `consult`, etc.)
   `(vertico-current ((,class (:background ,highlight :foreground ,fg))))
   `(consult-line-number ((,class (:foreground ,sea-blue :weight bold))))

   ;; Add any additional faces you need for your particular Omarchy
   ;; extensions here.
   )

  ;; Make the theme available
  (when (boundp 'omarchy--available-themes)
    (add-to-list 'omarchy--available-themes 'wild-atlantic-way-light)))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'wild-atlantic-way-light)

;; Local Variables:
;; no-byte-compile: t
;; End:
;;; wild-atlantic-way-light.el ends here
