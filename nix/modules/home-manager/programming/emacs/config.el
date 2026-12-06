;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-font (font-spec :family "MesloLGS Nerd Font" :size 16))
(setq doom-theme 'catppuccin)
(setq catppuccin-flavor 'mocha)

(setq shell-file-name (executable-find "bash"))
(setq-default vterm-shell "/run/current-system/sw/bin/nu")
(setq-default explicit-shell-file-name "/run/current-system/sw/bin/nu")

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/org/")
(setq org-roam-directory (file-truename "~/org/org-roam"))
(org-roam-db-autosync-mode)

(setq elfeed-org-files
      (list (expand-file-name "elfeed.org" org-directory)))
(setq elfeed-update-interval 1800)
(map! :leader
      :desc "RSS" "o s" #'elfeed)

(require 'emms-setup)
(emms-all)
(setq emms-player-list '(emms-player-mpv))
(map! :leader
      :desc "Emms" "e" #'emms)
(setq emms-source-file-default-directory "~/Music/")


;; Load SLY
;;(require 'sly)
;; Set the default Lisp implementation (e.g., SBCL)
;;(setq inferior-lisp-program "sbcl")
;; Set up keybindings for SLY
;;(map! :leader
;;      :desc "SLY" "m s" #'sly)

;; Emacs-everywhere config
;; See: https://github.com/tecosaur/emacs-everywhere/wiki/Custom-app-info-functions-for-less-common-compositors#hyprland and https://github.com/tecosaur/emacs-everywhere/issues/50#issuecomment-3678533522
(defun my/get-current-hyprland-signature ()
  (let* ((hypr-dir (format "/run/user/%d/hypr/" (user-uid)))
         (sigs (when (file-directory-p hypr-dir)
                 (directory-files hypr-dir nil "^[^.]" t))))
    (cl-find-if (lambda (sig)
                  (file-exists-p
                   (expand-file-name (concat sig "/.socket.sock") hypr-dir)))
                sigs)))

(defun my/update-hyprland-signature ()
  (when (getenv "WAYLAND_DISPLAY")
    (let ((new-sig (my/get-current-hyprland-signature)))
      (if new-sig
          (progn
            (setenv "HYPRLAND_INSTANCE_SIGNATURE" new-sig)
            (message "✓ Updated HYPRLAND_INSTANCE_SIGNATURE to: %s" new-sig))
        (message "⚠ Could not find active Hyprland signature")))))


(after! emacs-everywhere
  (my/update-hyprland-signature)
  (add-to-list 'emacs-everywhere-system-configs
               '((wayland . Hyprland)
                 :focus-command ("hyprctl" "dispatch" "focuswindow" "address:%w")
                 :info-function emacs-everywhere--app-info-linux-hyprland))

  (defun emacs-everywhere--app-info-linux-hyprland ()
    (require 'json)
    (let* ((json-string (emacs-everywhere--call "hyprctl" "-j" "activewindow"))
           (json-object (json-read-from-string json-string))
           (window-id (alist-get 'address json-object))
           (app-name (alist-get 'class json-object))
           (window-title (alist-get 'title json-object))
           (window-at (alist-get 'at json-object))
           (window-size (alist-get 'size json-object))
           (window-geometry (list (if window-at (aref window-at 0) 0)
                                  (if window-at (aref window-at 1) 0)
                                  (if window-size (aref window-size 0) 800)
                                  (if window-size (aref window-size 1) 600))))
      (make-emacs-everywhere-app
       :id (or window-id "0x0")
       :class (or app-name "unknown")
       :title (or window-title "untitled")
       :geometry window-geometry))))


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;;(catppuccin-reload)
