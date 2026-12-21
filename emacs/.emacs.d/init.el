;; Stops startup message
(setq inhibit-splash-screen t)

;; maximize Screen on startup
(add-hook 'window-setup-hook' toggle-frame-maximized t)

;; Disable/enable  menu, toolbar, scrollbar  on startup
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

; Highlight the current line
(global-hl-line-mode 1)

; Add line numbers
(global-display-line-numbers-mode t)
;(setq display-line-numbers-type 'relative)


;; set default font
;;(set-face-attribute 'default nil :font "Cousine-20")

(set-face-attribute 'default nil :height 150)
;(set-face-attribute 'hl-line nil
;                    :background "#303030"
;                    :foreground nil)

; Follow symlink automatically
(setq vc-follow-symlinks t)

;------Package Management-----
(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'vertico)
  (package-install 'vertico))

(unless (package-installed-p 'marginalia)
  (package-install 'marginalia))

(unless (package-installed-p 'magit)
  (package-install 'magit))


;------------------------------

; Load prefered theme
;(load-theme 'wombat t) ;dark theme

;; set "gnu" style indenting for c
(setq c-default-style "linux"
      c-basic-offset 4)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(magit marginalia vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
