(setq user-full-name "AJ Montajes"
      user-mail-address "montajes@student.ubc.ca")

;; ============================================================================================================================================================

;; UI
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 12 :weight 'medium))
;; (set-face-attribute 'fixed-pitch nil :font "JetBrainsMono Nerd Font" :weight 'medium)
(set-face-attribute 'variable-pitch nil :font "Iosevka" :weight 'light :slant 'italic)
(setq doom-theme 'doom-gruvbox)
;; ============================================================================================================================================================

(setq auto-save-default t
      make-backup-files t)
(setq confirm-kill-emacs nil)

(setq +doom-dashboard-menu-sections (cl-subseq +doom-dashboard-menu-sections 0 2))

;; (add-hook! 'org-mode-hook #'mixed-pitch-mode)
;; (add-hook! 'org-mode-hook #'solaire-mode)
;; (setq mixed-pitch-variable-pitch-cursor nil)


;; Org Configuration
(setq org-directory "~/org/")

;; UI Configs
(setq inhibit-startup-message t)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(set-fringe-mode 10)
(setq visible-bell t)
(auto-save-mode)
(setq default-frame-alist '((undecorated . t)))
(setq-default line-spacing 2)

(modify-all-frames-parameters
 '((right-divider-width . 7)
   (internal-border-width . 7)))
(dolist (face '(window-divider
                window-divider-first-pixel
                window-divider-last-pixel))
  (face-spec-reset-face face)
  (set-face-foreground face (face-attribute 'default :background)))
(set-face-background 'fringe (face-attribute 'default :background))

(column-number-mode)
(global-display-line-numbers-mode t)
(global-set-key (kbd "C-x l") 'menu-bar--display-line-numbers-mode-relative)
(global-set-key (kbd "C-x L") 'menu-bar--display-line-numbers-mode-absolute)

(use-package org-modern)
