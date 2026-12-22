;;; -*- lexical-binding: t; -*-

;; Stops startup message
(setq inhibit-splash-screen t)

;; maximize Screen on startup
(add-hook 'window-setup-hook' toggle-frame-maximized t)

;; Disable/enable  menu, toolbar, scrollbar on startup
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

; Highlight the current line
(global-hl-line-mode 1)

; Add line numbers
(global-display-line-numbers-mode t)
;(setq display-line-numbers-type 'relative)

; Follow symlink automatically
(setq vc-follow-symlinks t)
	
;; --------------------
;; Catppuccin Theme only

;; (use-package catppuccin-theme
;;   :ensure t
;;   :demand t
;;   :config
;;   (setq catppuccin-flavor 'frappe)
;;   (load-theme 'catppuccin t))

;; ;; Toggle between Frappé and Latte
;; (defun my/toggle-theme ()
;;   "Toggle between Catppuccin Frappé and Latte."
;;   (interactive)
;;   (setq catppuccin-flavor
;;         (if (eq catppuccin-flavor 'frappe)
;;             'latte
;;           'frappe))
;;   (catppuccin-reload))

;; (global-set-key (kbd "<f5>") #'my/toggle-theme)


;; --------------------
;; Set default font size to 15 pt
(set-face-attribute 'default nil :height 140) ; Emacs uses 1/10 of a point
;; Set active line colored (orange)
;; (set-face-attribute 'hl-line nil
;;                    :background "#805040"
;;                    :foreground nil)

; Split windows with scratch (empty buffer)
(defun my/split-window-below-scratch ()
  "Split below and display the scratch buffer."
  (interactive)
  (split-window-below)
  (other-window 1)
  (switch-to-buffer "*scratch*"))

(defun my/split-window-right-scratch ()
  "Split right and display the scratch buffer."
  (interactive)
  (split-window-right)
  (other-window 1)
  (switch-to-buffer "*scratch*"))

(global-set-key (kbd "C-x 2") #'my/split-window-below-scratch)
(global-set-key (kbd "C-x 3") #'my/split-window-right-scratch)

;;; ------ Package Management ------

(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

;; Refresh package archive information if necessary
(unless package-archive-contents
  (package-refresh-contents))

;; Install use-package if missing
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

;; Automatically install missing packages
(setq use-package-always-ensure t)

;;; ------ Completion ------

(use-package vertico
  :init
  (vertico-mode 1))

(use-package marginalia
  :init
  (marginalia-mode 1))

;;; ------ Git ------
(use-package magit)

;;; ------ Window Management ------
(use-package window-numbering
  :config
  (window-numbering-mode 1))
;;; --------------------------------

;; --------------------
;; Theme selection between base16 and catppuccin

(use-package base16-theme
  :ensure t
  :demand t)

(use-package catppuccin-theme
  :ensure t
  :demand t)

(defvar my/dark-theme 'base16-atelier-savanna)
(defvar my/light-theme 'catppuccin)

;; Set Catppuccin flavour
(setq catppuccin-flavor 'latte)

;; Load Base16 at startup
(load-theme my/dark-theme t)

;; Toggle dark/light
(defun my/toggle-theme ()
  "Toggle between Base16 Savanna and Catppuccin Latte."
  (interactive)
  (if (memq my/dark-theme custom-enabled-themes)
      (progn
        (mapc #'disable-theme custom-enabled-themes)
        (load-theme my/light-theme t))
    (progn
      (mapc #'disable-theme custom-enabled-themes)
      (load-theme my/dark-theme t))))

(global-set-key (kbd "<f5>") #'my/toggle-theme)


;; set "gnu" style indenting for c
;(setq c-default-style "linux"
;      c-basic-offset 4)


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(base16-theme catppuccin-theme magit marginalia vertico
		  window-numbering)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
