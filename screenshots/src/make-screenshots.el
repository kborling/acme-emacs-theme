;;; make-screenshots.el --- Regenerate the README screenshots  -*- lexical-binding: t; -*-

;; Needs a Cairo build of Emacs and an X display.  Headless:
;;
;;   xvfb-run -s "-screen 0 1600x1000x24" emacs -Q -l screenshots/src/make-screenshots.el
;;
;; Writes screenshots/code.png and screenshots/org.png, then exits.

;;; Code:

(defconst shot-src (file-name-directory (or load-file-name buffer-file-name)))
(defconst shot-out (expand-file-name "../" shot-src))
(defconst shot-demo "/tmp/acme/"
  "Where dired lists the samples, so no home directory shows.")
(defconst shot-font (if (find-font (font-spec :family "Comic Code")) "Comic Code-12" "Monospace-12"))

(add-to-list 'custom-theme-load-path (expand-file-name "../../" shot-src))
(setq inhibit-startup-screen t
      ring-bell-function #'ignore
      tab-bar-close-button-show nil
      tab-bar-new-button-show nil
      tab-bar-tab-hints t
      tab-bar-separator (propertize " " 'display '(space :width (4)))
      org-hide-emphasis-markers nil
      dired-listing-switches "-AlhgG"   ; no owner or group
      dired-free-space nil)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(set-face-attribute 'default nil :font shot-font)
(load-theme 'acme t)
;; The resize is asynchronous; wait for it, or windows lay out too narrow.
(set-frame-size nil 1600 1000 t)
(let ((tries 0))
  (while (and (< (frame-pixel-width) 1500) (< (setq tries (1+ tries)) 50))
    (sit-for 0.1)))
(global-hl-line-mode)
(show-paren-mode)
(tab-bar-mode)

(make-directory shot-demo t)
(dolist (f '("ring.c" "notes.org" "fix.diff"))
  (copy-file (expand-file-name f shot-src) shot-demo t))

(defun shot-open (file)
  "Visit FILE from the staged sources, with line numbers."
  (find-file (expand-file-name file shot-src))
  (display-line-numbers-mode)
  (goto-char (point-min)))

(defun shot-export (name)
  "Redraw, then write the selected frame to screenshots/NAME.png."
  (redisplay t)
  (sit-for 0.5)
  (message nil)                         ; fontifying can leave a message
  (redisplay t)
  (with-temp-file (expand-file-name (concat name ".png") shot-out)
    (set-buffer-multibyte nil)
    (insert (x-export-frames nil 'png))))

;; Tab 1: C beside the diff that produced it, with a region and a paren match.
(shot-open "ring.c")
(split-window-right)
(other-window 1)
(find-file (expand-file-name "fix.diff" shot-src))
(other-window 1)
(re-search-forward "^size_t ring_write")
(beginning-of-line)
(set-mark (point))
(forward-line 3)
(activate-mark)
(re-search-forward "ring_free(r)" nil t)
(backward-char)

;; Tab 2: the Org notes beside dired.
(tab-bar-new-tab)
(shot-open "notes.org")
(org-mode)
(split-window-right)
(other-window 1)
(dired shot-demo)
(other-window 1)
(re-search-forward "^  Options:")

;; Two more tabs so inactive tabs show.
(tab-bar-new-tab)
(switch-to-buffer "*scratch*")
(tab-bar-new-tab)
(switch-to-buffer "*Messages*")

(tab-bar-select-tab 1)
(shot-export "code")
(tab-bar-select-tab 2)
(shot-export "org")
(kill-emacs 0)

;;; make-screenshots.el ends here
