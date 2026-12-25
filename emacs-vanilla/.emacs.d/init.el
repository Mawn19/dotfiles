;;; -*- lexical-binding: t; -*-

;; Stops startup message
(setq inhibit-splash-screen t)

;; Put the cursor in the scratch buffer at startup
;; -- this still does not work!
;; -- At startup the cursor is within treemacs!
;; Notice: fix this.
(setq initial-buffer-choice "*scratch*")

;; maximize Screen on startup
(add-hook 'window-setup-hook' toggle-frame-maximized t)

;;; Minibuffer options
(setq default-directory "~/")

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

;Automatic line wrapping
(global-visual-line-mode 1)

;; --------------------
;; Set default font size
(set-face-attribute 'default nil :height 130) ; Emacs uses 1/10 of a point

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
  :ensure t
  :init
  (vertico-mode 1)
  (vertico-reverse-mode 1))

(use-package marginalia
  :init
  (marginalia-mode 1))

;;; ------ Git ------
(use-package magit)

;;;------ Window Management ------
(use-package window-numbering
  :config
  (window-numbering-mode 1))
;;;-------------------------------

;;; Orderless
(unless (package-installed-p 'orderless)
  (package-refresh-contents)
  (package-install 'orderless))

;; -----------------------------------------
;; Orderless
;; -----------------------------------------

(require 'orderless)

(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides
      '((file (styles basic partial-completion))))

;; -----------------------------------------
;; Treemacs
;; ----------------------------------------
(use-package treemacs
  :ensure t
  :defer t
  :bind
  (("C-c t" . treemacs)
   ("C-c T" . treemacs-select-window))
  :config
  (setq treemacs-width 30
        treemacs-is-never-other-window t))

;; Treemacs configuration
(require 'treemacs)

(setq treemacs-width 30
      treemacs-is-never-other-window t)

;; Keybindings
(global-set-key (kbd "C-c t") #'treemacs)
(global-set-key (kbd "C-c T") #'treemacs-select-window)

;; Show Treemacs at startup
(add-hook 'emacs-startup-hook
          #'treemacs)
;; -----------------------------------------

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

;; -----------------------------------------
;; C / C++ Development
;; -----------------------------------------

;; C and C++ indentation
(setq-default c-basic-offset 4)
(setq-default indent-tabs-mode nil)

;; Use GNU Arm compiler through the build system.
(setq c-default-style "linux")

;; Enable electric indentation
(add-hook 'c-mode-hook #'electric-indent-local-mode)
(add-hook 'c++-mode-hook #'electric-indent-local-mode)

;; Line numbers for programming
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; Highlight current line
(add-hook 'prog-mode-hook #'hl-line-mode)

;; -----------------------------------------
;; Eglot / Clangd
;; -----------------------------------------

(use-package eglot
  :ensure nil
  :hook ((c-mode . eglot-ensure)
         (c++-mode . eglot-ensure))
  :config
  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode)
                 . ("clangd"
                    "--background-index"
                    "--clang-tidy"
                    "--completion-style=detailed")))

  (setq eglot-autoshutdown t)
  (setq eglot-events-buffer-size 0))

;; -----------------------------------------
;;  Corfu
;; -----------------------------------------
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode 1)
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 1)
  (corfu-cycle t)
  :config
  (corfu-popupinfo-mode 1))

;; -----------------------------------------
;;  Eshell configuration
;; -----------------------------------------
(defun my/open-eshell ()
  "Open Eshell in the Projects directory."
  (interactive)
  (let ((default-directory "~/Projects/"))
    (eshell t)))

(global-set-key (kbd "C-c e") #'my/open-eshell)
;; -----------------------------------------


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(base16-theme catppuccin-theme corfu magit marginalia orderless
                  treemacs vertico window-numbering winum)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
