;;; acme-theme.el --- A color theme based on Acme & Sam from Plan 9  -*- lexical-binding: t; -*-

;; Copyright (C) 2020 Ian Yi-En Pan

;; Author: Ian Y.E. Pan
;; URL: https://github.com/ianpan870102/acme-emacs-theme
;; Version: 1.0.0

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;; A color theme for Emacs based on Acme & Sam from Plan 9

;;; Credits:
;; This theme was modified from John Louis Del Rosario's plan9-theme.el

;;; Code:

(defgroup acme-theme nil
  "Options for acme theme."
  :group 'faces)

(defcustom acme-theme-black-fg nil
  "If non-nil, foreground will be pure black instead of the default dark grey."
  :group 'acme-theme
  :type 'boolean)

(deftheme acme "A color theme based on Acme & Sam")

;;; Color palette

(let ((class '((class color) (min-colors 89)))
      (bg              "#FFFFE8") ; default bg
      (bg-alt          "#EFEFD8")
      (bg-dark         "#E5E5D0")
      (fg              (if acme-theme-black-fg "#000000" "#444444")) ; default fg
      (fg-alt          "#B8B09A")
      (fg-dark         "#988D6D")
      (fg-light        "#CCCCB7")
      (highlight       "#E8EB98")
      (highlight-alt   "#E8EBC8")

      ;; Standardized palette
      (acme-cyan            "#007777")
      (acme-cyan-light      "#A8EFEB")
      (acme-red             "#880000")
      (acme-red-light       "#F8E8E8")
      (acme-yellow          "#888838")
      (acme-yellow-light    "#F8FCE8")
      (acme-green           "#005500")
      (acme-green-alt       "#006600")
      (acme-green-light     "#E8FCE8")
      (acme-blue            "#1054AF")
      (acme-blue-light      "#E1FAFF")
      (acme-purple          "#555599")
      (acme-purple-light    "#FFEAFF"))

;;; Theme Faces
  (custom-theme-set-faces
   'acme

;;;; Built-in

;;;;; basic coloring
   `(button                                       ((t (:underline t))))
   `(link                                         ((t (:foreground "#0066cc":weight normal))))
   `(highlight                                    ((t (:inherit link :underline t)))) ; link hover
   `(link-visited                                 ((t (:foreground ,acme-purple :underline t :weight normal))))
   `(default                                      ((t (:foreground ,fg :background ,bg))))
   `(cursor                                       ((t (:foreground ,bg :background ,fg))))
   `(escape-glyph                                 ((t (:foreground ,acme-cyan-light :bold nil))))
   `(fringe                                       ((t (:foreground ,fg :background ,bg))))
   `(line-number                                  ((t (:foreground ,fg :background ,bg-alt))))
   `(line-number-current-line                     ((t (:foreground ,fg :background ,bg-alt))))
   `(header-line                                  ((t (:foreground ,fg :background ,acme-blue-light :box t))))
   `(success                                      ((t (:foreground ,acme-green :weight normal))))
   `(warning                                      ((t (:foreground ,acme-red :weight normal))))
   `(error                                        ((t (:foreground ,acme-red :bold t))))
   `(shadow                                       ((t (:foreground ,fg-dark))))
   `(underline                                    ((t (:underline t))))
   `(tooltip                                      ((t (:foreground ,fg :background ,acme-yellow-light))))
   `(border                                       ((t (:background ,bg-dark :foreground ,fg))))
   `(internal-border                              ((t (:background ,bg :foreground ,fg))))
   `(Info-quoted                                  ((t (:inherit font-lock-constant-face))))
   `(bookmark-face                                ((t (:foreground ,acme-purple :background ,acme-purple-light))))
   `(eldoc-highlight-function-argument            ((t (:foreground ,acme-blue :weight bold))))

;;;;; widget/custom
   `(widget-field                                 ((t (:foreground ,fg :background ,bg-alt :box (:line-width 1 :color ,fg-light)))))
   `(widget-button                                ((t (:underline t))))
   `(widget-button-pressed                        ((t (:foreground ,acme-red))))
   `(widget-documentation                         ((t (:foreground ,acme-green))))
   `(custom-button                                ((t (:foreground ,fg :background ,acme-blue-light :box (:line-width 1 :color ,acme-cyan)))))
   `(custom-button-mouse                          ((t (:foreground ,fg :background ,acme-cyan-light :box (:line-width 1 :color ,acme-cyan)))))
   `(custom-button-pressed                        ((t (:foreground ,fg :background ,highlight :box (:line-width 1 :color ,acme-cyan)))))
   `(custom-variable-tag                          ((t (:foreground ,acme-blue :weight bold))))
   `(custom-group-tag                             ((t (:foreground ,acme-blue :weight bold :height 1.2))))
   `(custom-state                                 ((t (:foreground ,acme-green))))

;;;;; tab-bar
   `(tab-bar                                      ((t (:foreground ,fg-dark :background ,bg-dark))))
   `(tab-bar-tab                                  ((t (:foreground ,fg :background ,acme-blue-light :weight bold
                                                                   :box (:line-width (4 . 2) :color ,acme-blue-light)))))
   `(tab-bar-tab-inactive                         ((t (:foreground ,fg-dark :background ,bg-dark
                                                                   :box (:line-width (4 . 2) :color ,bg-dark)))))
   `(tab-bar-tab-group-current                    ((t (:inherit tab-bar-tab :foreground ,acme-blue))))
   `(tab-bar-tab-group-inactive                   ((t (:inherit tab-bar-tab-inactive :foreground ,acme-blue))))

;;;;; tab-line
   `(tab-line                                     ((t (:foreground ,fg-dark :background ,bg-dark))))
   `(tab-line-tab                                 ((t (:foreground ,fg :background ,bg-alt
                                                                   :box (:line-width (4 . 2) :color ,bg-alt)))))
   `(tab-line-tab-current                         ((t (:foreground ,fg :background ,acme-blue-light :weight bold
                                                                   :box (:line-width (4 . 2) :color ,acme-blue-light)))))
   `(tab-line-tab-inactive                        ((t (:foreground ,fg-dark :background ,bg-dark
                                                                   :box (:line-width (4 . 2) :color ,bg-dark)))))
   `(tab-line-tab-modified                        ((t (:foreground ,acme-red))))
   `(tab-line-highlight                           ((t (:foreground ,fg :background ,acme-cyan-light))))
   `(tab-line-close-highlight                     ((t (:foreground ,acme-red))))

;;;;; completions/icomplete
   `(completions-annotations                      ((t (:foreground ,acme-yellow))))
   `(completions-common-part                      ((t (:foreground ,acme-blue :weight bold))))
   `(completions-first-difference                 ((t (:foreground ,acme-red))))
   `(completion-preview                           ((t (:foreground ,fg-alt))))
   `(completion-preview-exact                     ((t (:foreground ,fg-dark :underline t))))
   `(icomplete-first-match                        ((t (:foreground ,acme-blue :weight bold))))
   `(icomplete-selected-match                     ((t (:background ,acme-blue-light :weight bold))))
   `(icomplete-section                            ((t (:foreground ,acme-green :weight bold))))

;;;;; compilation
   `(compilation-column-face                      ((t (:foreground ,acme-yellow :background ,acme-yellow-light))))
   `(compilation-column-number                    ((t (:foreground ,acme-yellow :background ,acme-yellow-light))))
   `(compilation-error-face                       ((t (:foreground ,acme-red :weight normal :underline t))))
   `(compilation-face                             ((t (:foreground ,fg))))
   `(compilation-info-face                        ((t (:foreground ,acme-blue))))
   `(compilation-info                             ((t (:foreground ,acme-blue :underline t))))
   `(compilation-line-face                        ((t (:foreground ,acme-purple))))
   `(compilation-line-number                      ((t (:foreground ,acme-yellow :background ,acme-yellow-light))))
   `(compilation-message-face                     ((t (:foreground ,acme-blue))))
   `(compilation-warning-face                     ((t (:foreground ,acme-yellow :weight normal :underline t))))
   `(compilation-mode-line-exit                   ((t (:foreground ,acme-cyan :weight normal))))
   `(compilation-mode-line-fail                   ((t (:foreground ,acme-red :weight normal))))
   `(compilation-mode-line-run                    ((t (:foreground ,acme-purple :weight normal))))
   `(compilation-error                            ((t (:foreground ,acme-red))))
   `(compilation-warning                          ((t (:foreground ,acme-yellow))))

;;;;; flymake/flyspell
   `(flymake-error                                ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-red)))
                                                   (t (:foreground ,acme-red :underline t))))
   `(flymake-warning                              ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-yellow)))
                                                   (t (:foreground ,acme-yellow :underline t))))
   `(flymake-note                                 ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-cyan)))
                                                   (t (:foreground ,acme-cyan :underline t))))
   `(flyspell-duplicate                           ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-yellow)))
                                                   (t (:foreground ,acme-yellow :underline t))))
   `(flyspell-incorrect                           ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-red)))
                                                   (t (:foreground ,acme-red :underline t))))

;;;;; grep
   `(grep-context-face                            ((t (:foreground ,fg-alt))))
   `(grep-error-face                              ((t (:foreground ,acme-red :weight normal :underline t))))
   `(grep-hit-face                                ((t (:foreground ,acme-purple :weight normal))))
   `(grep-match-face                              ((t (:foreground ,acme-cyan :weight normal))))
   `(match                                        ((t (:background ,acme-cyan :foreground ,acme-cyan-light))))

;;;;; ag
   `(ag-hit-face                                  ((t (:foreground ,acme-green :weight normal))))
   `(ag-match-face                                ((t (:foreground ,acme-cyan :background ,acme-cyan-light :weight normal))))

;;;;; isearch
   `(isearch                                      ((t (:foreground ,fg :weight normal :background ,acme-cyan-light))))
   `(isearch-fail                                 ((t (:foreground ,fg :weight normal :background ,acme-red))))
   `(lazy-highlight                               ((t (:foreground ,fg :weight normal :background ,acme-blue-light))))

   `(menu                                         ((t (:foreground ,bg :background ,fg))))
   `(minibuffer-prompt                            ((t (:foreground ,fg :weight normal))))
   `(region                                       ((,class (:foreground ,fg :background ,highlight :extend nil))))
   `(secondary-selection                          ((t (:background ,acme-green-light))))
   `(trailing-whitespace                          ((t (:background ,acme-red-light))))
   `(vertical-border                              ((t (:foreground ,acme-cyan))))

;;;;; font lock
   `(font-lock-builtin-face                       ((t (:foreground ,fg :weight normal))))
   `(font-lock-function-name-face                 ((t (:foreground ,fg :weight normal))))
   `(font-lock-string-face                        ((t (:foreground ,acme-red))))
   `(font-lock-keyword-face                       ((t (:foreground ,acme-blue :weight bold)))) ; if, else, for, while, return...
   `(font-lock-type-face                          ((t (:foreground ,fg :weight bold)))) ; int, float, string, void...
   `(font-lock-constant-face                      ((t (:foreground ,fg :weight bold)))) ; NULL, nullptr, true, false...
   `(font-lock-variable-name-face                 ((t (:foreground ,fg :weight normal))))
   `(font-lock-comment-face                       ((t (:foreground ,acme-green :italic nil))))
   `(font-lock-comment-delimiter-face             ((t (:foreground ,acme-green :italic nil))))
   `(font-lock-doc-face                           ((t (:foreground ,acme-yellow :italic nil))))
   `(font-lock-negation-char-face                 ((t (:foreground ,acme-red :weight normal))))
   `(font-lock-preprocessor-face                  ((t (:foreground ,acme-red :weight normal))))
   `(font-lock-regexp-grouping-construct          ((t (:foreground ,acme-purple :weight normal))))
   `(font-lock-regexp-grouping-backslash          ((t (:foreground ,acme-purple :weight normal))))
   `(font-lock-warning-face                       ((t (:foreground ,acme-red :weight normal))))
   ;; Emacs 29+ / tree-sitter
   `(font-lock-function-call-face                 ((t (:foreground ,fg))))
   `(font-lock-variable-use-face                  ((t (:foreground ,fg))))
   `(font-lock-property-name-face                 ((t (:foreground ,fg))))
   `(font-lock-property-use-face                  ((t (:foreground ,fg))))
   `(font-lock-number-face                        ((t (:foreground ,fg))))
   `(font-lock-operator-face                      ((t (:foreground ,fg))))
   `(font-lock-bracket-face                       ((t (:foreground ,fg))))
   `(font-lock-delimiter-face                     ((t (:foreground ,fg))))
   `(font-lock-punctuation-face                   ((t (:foreground ,fg))))
   `(font-lock-misc-punctuation-face              ((t (:foreground ,fg))))
   `(font-lock-escape-face                        ((t (:foreground ,acme-purple))))
   `(font-lock-regexp-face                        ((t (:foreground ,acme-purple))))

;;;;; table
   `(table-cell                                   ((t (:background ,bg-alt))))

;;;;; ledger
   `(ledger-font-directive-face                   ((t (:foreground ,acme-cyan))))
   `(ledger-font-periodic-xact-face               ((t (:inherit ledger-font-directive-face))))
   `(ledger-font-posting-account-face             ((t (:foreground ,acme-blue))))
   `(ledger-font-posting-amount-face              ((t (:foreground ,acme-red))))
   `(ledger-font-posting-date-face                ((t (:foreground ,acme-red :weight normal))))
   `(ledger-font-payee-uncleared-face             ((t (:foreground ,acme-purple))))
   `(ledger-font-payee-cleared-face               ((t (:foreground ,fg))))
   `(ledger-font-payee-pending-face               ((t (:foreground ,acme-yellow))))
   `(ledger-font-xact-highlight-face              ((t (:background ,bg-alt))))

;;;; Third-party


;;;;; anzu
   `(anzu-mode-line                               ((t (:foreground ,acme-yellow :background ,acme-yellow-light :weight normal))))

;;;;; clojure-mode
   `(clojure-interop-method-face                  ((t (:inherit font-lock-function-name-face))))

;;;;; clojure-test-mode
   `(clojure-test-failure-face                    ((t (:foreground ,acme-red :weight normal :underline t))))
   `(clojure-test-error-face                      ((t (:foreground ,acme-red :weight normal :underline t))))
   `(clojure-test-success-face                    ((t (:foreground ,acme-green :weight normal :underline t))))

;;;;; diff
   `(diff-added                                   ((,class (:foreground ,fg :background ,acme-green-light))
                                                   (t (:foreground ,fg :background ,acme-green-light))))
   `(diff-changed                                 ((t (:foreground ,acme-yellow))))
   `(diff-context                                 ((t (:foreground ,fg))))
   `(diff-removed                                 ((,class (:foreground ,fg :background ,acme-red-light))
                                                   (t (:foreground ,fg :background ,acme-red-light))))
   `(diff-refine-added                            ((t :inherit diff-added :background ,acme-green-light :weight bold :underline t)))
   `(diff-refine-change                           ((t :inherit diff-changed :weight normal)))
   `(diff-refine-removed                          ((t :inherit diff-removed :background ,acme-red-light :weight bold :underline t)))
   `(diff-header                                  ((,class (:foreground ,fg :weight normal))
                                                   (t (:foreground ,acme-purple-light :weight normal))))
   `(diff-file-header                             ((,class (:foreground ,fg :background ,acme-cyan-light :weight normal))
                                                   (t (:foreground ,fg :background ,acme-cyan-light :weight normal))))
   `(diff-hunk-header                             ((,class (:foreground ,acme-green :weight normal))
                                                   (t (:foreground ,acme-green :weight normal))))
   `(diff-refine-changed                          ((t :inherit diff-changed :background ,acme-yellow-light :weight bold)))
   `(diff-indicator-added                         ((t (:inherit diff-added :foreground ,acme-green))))
   `(diff-indicator-changed                       ((t (:inherit diff-changed))))
   `(diff-indicator-removed                       ((t (:inherit diff-removed :foreground ,acme-red))))

;;;;; ediff
   `(ediff-current-diff-A                         ((t (:background ,acme-red-light :extend t))))
   `(ediff-current-diff-B                         ((t (:background ,acme-green-light :extend t))))
   `(ediff-current-diff-C                         ((t (:background ,acme-blue-light :extend t))))
   `(ediff-fine-diff-A                            ((t (:foreground ,acme-red :background ,acme-red-light :weight bold :underline t))))
   `(ediff-fine-diff-B                            ((t (:foreground ,acme-green :background ,acme-green-light :weight bold :underline t))))
   `(ediff-fine-diff-C                            ((t (:foreground ,acme-blue :background ,acme-blue-light :weight bold :underline t))))
   `(ediff-even-diff-A                            ((t (:background ,bg-alt))))
   `(ediff-even-diff-B                            ((t (:background ,bg-alt))))
   `(ediff-odd-diff-A                             ((t (:background ,bg-dark))))
   `(ediff-odd-diff-B                             ((t (:background ,bg-dark))))

;;;;; smerge
   `(smerge-upper                                 ((t (:background ,acme-red-light :extend t))))
   `(smerge-lower                                 ((t (:background ,acme-green-light :extend t))))
   `(smerge-markers                               ((t (:foreground ,fg-dark :background ,bg-dark :extend t))))
   `(smerge-refined-added                         ((t (:foreground ,acme-green :weight bold :underline t))))
   `(smerge-refined-removed                       ((t (:foreground ,acme-red :weight bold :underline t))))
;;;;; dired/dired+/dired-subtree
   `(dired-directory                              ((t (:foreground ,acme-blue :weight bold))))
   `(diredp-display-msg                           ((t (:foreground ,acme-blue))))
   `(diredp-compressed-file-suffix                ((t (:foreground ,acme-purple))))
   `(diredp-date-time                             ((t (:foreground ,acme-green))))
   `(diredp-deletion                              ((t (:foreground ,acme-red))))
   `(diredp-deletion-file-name                    ((t (:foreground ,acme-red))))
   `(diredp-dir-heading                           ((t (:foreground ,acme-blue :background ,acme-blue-light :weight bold))))
   `(diredp-dir-priv                              ((t (:foreground ,acme-blue))))
   `(diredp-exec-priv                             ((t (:foreground ,acme-yellow))))
   `(diredp-executable-tag                        ((t (:foreground ,acme-yellow))))
   `(diredp-file-name                             ((t (:foreground ,fg))))
   `(diredp-file-suffix                           ((t (:foreground ,acme-yellow))))
   `(diredp-flag-mark                             ((t (:foreground ,acme-cyan))))
   `(diredp-flag-mark-line                        ((t (:foreground ,acme-cyan))))
   `(diredp-ignored-file-name                     ((t (:foreground ,fg-light))))
   `(diredp-link-priv                             ((t (:foreground ,acme-purple))))
   `(diredp-mode-line-flagged                     ((t (:foreground ,acme-yellow))))
   `(diredp-mode-line-marked                      ((t (:foreground ,acme-yellow))))
   `(diredp-no-priv                               ((t (:foreground ,fg))))
   `(diredp-number                                ((t (:foreground ,acme-blue))))
   `(diredp-other-priv                            ((t (:foreground ,fg))))
   `(diredp-rare-priv                             ((t (:foreground ,fg))))
   `(diredp-read-priv                             ((t (:foreground ,fg))))
   `(diredp-symlink                               ((t (:foreground ,fg :background ,acme-blue-light))))
   `(diredp-write-priv                            ((t (:foreground ,fg))))
   `(diredp-dir-name                              ((t (:foreground ,acme-blue :weight bold))))
   `(dired-subtree-depth-1-face                   ((t (:background ,bg))))
   `(dired-subtree-depth-2-face                   ((t (:background ,bg))))
   `(dired-subtree-depth-3-face                   ((t (:background ,bg))))

;;;;; elfeed
   `(elfeed-search-date-face                      ((t (:foreground ,acme-blue))))
   `(elfeed-search-title-face                     ((t (:foreground ,fg))))
   `(elfeed-search-unread-title-face              ((t (:foreground ,fg))))
   `(elfeed-search-feed-face                      ((t (:foreground ,acme-green))))
   `(elfeed-search-tag-face                       ((t (:foreground ,acme-red))))
   `(elfeed-search-unread-count-face              ((t (:foreground ,fg))))

;;;;; erc
   `(erc-default-face                             ((t (:foreground ,fg))))
   `(erc-header-line                              ((t (:inherit header-line))))
   `(erc-action-face                              ((t (:inherit erc-default-face))))
   `(erc-bold-face                                ((t (:inherit erc-default-face :weight normal))))
   `(erc-underline-face                           ((t (:underline t))))
   `(erc-error-face                               ((t (:inherit font-lock-warning-face))))
   `(erc-prompt-face                              ((t (:foreground ,acme-green :background ,acme-green-light :weight normal))))
   `(erc-timestamp-face                           ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(erc-direct-msg-face                          ((t (:inherit erc-default))))
   `(erc-notice-face                              ((t (:foreground ,fg-light))))
   `(erc-highlight-face                           ((t (:background ,highlight))))
   `(erc-input-face                               ((t (:foreground ,fg :background ,bg-alt))))
   `(erc-current-nick-face                        ((t (:foreground ,fg :background ,acme-cyan-light :weight normal
                                                                   :box (:line-width 1 :style released-button)))))
   `(erc-nick-default-face                        ((t (:weight normal :background ,bg-alt))))
   `(erc-my-nick-face                             ((t (:foreground ,fg :background ,acme-cyan-light :weight normal
                                                                   :box (:line-width 1 :style released-button)))))
   `(erc-nick-msg-face                            ((t (:inherit erc-default))))
   `(erc-fool-face                                ((t (:inherit erc-default))))
   `(erc-pal-face                                 ((t (:foreground ,acme-purple :weight normal))))
   `(erc-dangerous-host-face                      ((t (:inherit font-lock-warning-face))))
   `(erc-keyword-face                             ((t (:foreground ,acme-yellow :weight normal))))

  ;;;;; evil
   `(evil-search-highlight-persist-highlight-face ((t (:inherit lazy-highlight))))

;;;;; flx
   `(flx-highlight-face                           ((t (:foreground ,acme-yellow :background ,acme-green-light
                                                                   :weight normal :underline t))))

;;;;; company
   `(company-tooltip                              ((t (:background ,acme-blue-light))))
   `(company-tooltip-selection                    ((t (:background ,acme-cyan-light))))
   `(company-tooltip-common                       ((t (:foreground ,acme-blue :bold t))))
   `(company-tooltip-annotation                   ((t (:foreground ,acme-yellow :italic t)))) ; parameter hints etc.
   `(company-scrollbar-fg                         ((t (:background ,acme-cyan))))
   `(company-scrollbar-bg                         ((t (:background ,acme-cyan-light))))
   `(company-preview-common                       ((t (:foreground ,fg :background ,acme-cyan-light))))
   `(company-preview                              ((t (:foreground ,fg-dark :background ,acme-cyan-light))))
   `(company-tooltip-common-selection             ((t (:foreground ,acme-blue :bold t))))
   `(company-tooltip-annotation-selection         ((t (:foreground ,acme-yellow :italic t))))
   `(company-tooltip-mouse                        ((t (:background ,highlight))))

;;;;; corfu
   `(corfu-default                                ((t (:foreground ,fg :background ,acme-blue-light))))
   `(corfu-current                                ((t (:foreground ,fg :background ,acme-cyan-light :weight bold))))
   `(corfu-bar                                    ((t (:background ,acme-cyan))))
   `(corfu-border                                 ((t (:background ,acme-cyan))))
   `(corfu-annotations                            ((t (:foreground ,acme-yellow))))
   `(corfu-deprecated                             ((t (:foreground ,fg-alt :strike-through t))))

;;;;; vertico/orderless/marginalia/consult/embark
   `(vertico-current                              ((t (:background ,acme-blue-light :extend t))))
   `(vertico-multiline                            ((t (:foreground ,fg-dark))))
   `(vertico-group-title                          ((t (:foreground ,acme-green :weight bold))))
   `(vertico-group-separator                      ((t (:foreground ,acme-green :strike-through t))))
   `(orderless-match-face-0                       ((t (:foreground ,acme-blue :weight bold))))
   `(orderless-match-face-1                       ((t (:foreground ,acme-red :weight bold))))
   `(orderless-match-face-2                       ((t (:foreground ,acme-green :weight bold))))
   `(orderless-match-face-3                       ((t (:foreground ,acme-purple :weight bold))))
   `(marginalia-key                               ((t (:foreground ,acme-blue))))
   `(marginalia-value                             ((t (:foreground ,acme-cyan))))
   `(marginalia-documentation                     ((t (:foreground ,acme-yellow))))
   `(marginalia-file-name                         ((t (:foreground ,fg))))
   `(marginalia-file-priv-dir                     ((t (:foreground ,acme-blue))))
   `(marginalia-file-priv-read                    ((t (:foreground ,acme-green))))
   `(marginalia-file-priv-write                   ((t (:foreground ,acme-yellow))))
   `(marginalia-file-priv-exec                    ((t (:foreground ,acme-red))))
   `(marginalia-date                              ((t (:foreground ,acme-purple))))
   `(marginalia-size                              ((t (:foreground ,acme-green))))
   `(consult-async-split                          ((t (:inherit warning))))
   `(consult-key                                  ((t (:foreground ,acme-blue))))
   `(consult-line-number                          ((t (:inherit line-number))))
   `(consult-separator                            ((t (:foreground ,fg-light))))
   `(embark-keybinding                            ((t (:foreground ,acme-blue))))
   `(embark-keybinding-repeat                     ((t (:inherit bold))))
   `(embark-collect-group-title                   ((t (:foreground ,acme-green :weight bold))))
   `(embark-collect-zebra-highlight               ((t (:background ,bg-alt))))

;;;;; helm
   `(helm-header                                  ((t (:foreground ,acme-green :background ,bg :extend t))))
   `(helm-source-header                           ((t (:foreground ,acme-blue :background ,acme-blue-light :weight bold :extend t))))
   `(helm-selection                               ((t (:background ,acme-cyan-light :extend t))))
   `(helm-selection-line                          ((t (:background ,bg-alt))))
   `(helm-visible-mark                            ((t (:background ,highlight))))
   `(helm-candidate-number                        ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(helm-separator                               ((t (:foreground ,acme-red))))
   `(helm-time-zone-current                       ((t (:foreground ,acme-green))))
   `(helm-time-zone-home                          ((t (:foreground ,acme-red))))
   `(helm-bookmark-addressbook                    ((t (:foreground ,acme-yellow))))
   `(helm-bookmark-directory                      ((t (:inherit helm-ff-directory))))
   `(helm-bookmark-file                           ((t (:inherit helm-ff-file))))
   `(helm-bookmark-gnus                           ((t (:foreground ,acme-purple))))
   `(helm-bookmark-info                           ((t (:foreground ,acme-green))))
   `(helm-bookmark-man                            ((t (:foreground ,acme-yellow))))
   `(helm-bookmark-w3m                            ((t (:foreground ,acme-purple))))
   `(helm-buffer-not-saved                        ((t (:foreground ,acme-red))))
   `(helm-buffer-process                          ((t (:foreground ,acme-cyan))))
   `(helm-buffer-saved-out                        ((t (:foreground ,fg))))
   `(helm-buffer-size                             ((t (:foreground ,fg-dark))))
   `(helm-ff-directory                            ((t (:foreground ,acme-blue :weight bold))))
   `(helm-ff-file                                 ((t (:foreground ,fg))))
   `(helm-ff-file-extension                       ((t (:foreground ,fg))))
   `(helm-ff-executable                           ((t (:foreground ,acme-green))))
   `(helm-ff-invalid-symlink                      ((t (:foreground ,acme-red :weight bold))))
   `(helm-ff-symlink                              ((t (:foreground ,acme-purple :weight bold))))
   `(helm-ff-prefix                               ((t (:foreground ,fg :background ,highlight))))
   `(helm-grep-cmd-line                           ((t (:foreground ,acme-cyan))))
   `(helm-grep-file                               ((t (:foreground ,acme-purple))))
   `(helm-grep-finish                             ((t (:foreground ,acme-green))))
   `(helm-grep-lineno                             ((t (:foreground ,acme-yellow))))
   `(helm-grep-match                              ((t (:inherit helm-match))))
   `(helm-grep-running                            ((t (:foreground ,acme-red))))
   `(helm-match                                   ((t (:foreground ,acme-blue :weight bold))))
   `(helm-match-item                              ((t (:inherit isearch))))
   `(helm-moccur-buffer                           ((t (:foreground ,acme-cyan))))
   `(helm-mu-contacts-address-face                ((t (:foreground ,fg-dark))))
   `(helm-mu-contacts-name-face                   ((t (:foreground ,fg))))

;;;;; highlight-symbol
   `(highlight-symbol-face                        ((t (:background ,bg-alt))))

;;;;; highlight-numbers
   `(highlight-numbers-number                     ((t (:foreground ,acme-blue))))

;;;;; highlight-operators
   `(highlight-operators-face                     ((t (:foreground ,fg))))

;;;;; hl-todo
   `(hl-todo                                      ((t (:inverse-video t))))

;;;;; hl-line-mode
   `(hl-line                                      ((,class (:background ,bg-alt))))

;;;;; hl-sexp
   `(hl-sexp-face                                 ((,class (:background ,bg-alt))))

;;;;; ido-mode
   `(ido-first-match                              ((t (:foreground ,fg :weight normal))))
   `(ido-only-match                               ((t (:foreground ,fg :weight normal))))
   `(ido-subdir                                   ((t (:foreground ,acme-blue))))
   `(ido-indicator                                ((t (:foreground ,acme-yellow))))

;;;;; ido-vertical
   `(ido-vertical-first-match-face                ((t (:foreground ,fg :background ,acme-cyan-light :weight normal))))
   `(ido-vertical-only-match-face                 ((t (:foreground ,acme-red :background ,acme-red-light :weight normal))))
   `(ido-vertical-match-face                      ((t (:foreground ,fg :background ,acme-green-light
                                                                   :weight normal :underline t))))

;;;;; indent-guide
   `(indent-guide-face                            ((t (:foreground ,highlight))))

;;;;; ivy
   `(ivy-current-match                            ((t (:background ,acme-blue-light :underline t :extend t))))
   `(ivy-minibuffer-match-face-1                  ((t (:background ,bg-alt))))
   `(ivy-minibuffer-match-face-2                  ((t (:background ,acme-cyan-light))))
   `(ivy-minibuffer-match-face-3                  ((t (:background ,acme-purple-light))))
   `(ivy-minibuffer-match-face-4                  ((t (:background ,acme-blue-light))))
   `(ivy-confirm-face                             ((t (:foreground ,acme-green))))
   `(ivy-match-required-face                      ((t (:foreground ,acme-red :weight bold))))
   `(ivy-cursor                                   ((t (:foreground ,bg :background ,fg))))
   `(ivy-remote                                   ((t (:foreground ,acme-purple))))
   `(ivy-subdir                                   ((t (:foreground ,acme-blue))))
   `(swiper-line-face                             ((t (:background ,acme-blue-light :extend t))))

;;;;; js2-mode
   `(js2-warning                                  ((t (:underline ,acme-yellow))))
   `(js2-error                                    ((t (:foreground ,acme-red :weight normal))))
   `(js2-jsdoc-tag                                ((t (:foreground ,acme-purple))))
   `(js2-jsdoc-type                               ((t (:foreground ,acme-blue))))
   `(js2-jsdoc-value                              ((t (:foreground ,acme-cyan))))
   `(js2-function-param                           ((t (:foreground ,fg))))
   `(js2-external-variable                        ((t (:foreground ,acme-cyan))))

;;;;; linum-mode
   `(linum                                        ((t (:foreground ,fg-light))))

;;;;; lsp-mode
   `(lsp-face-highlight-textual                   ((t (:background ,bg-dark))))
   `(lsp-face-highlight-read                      ((t (:background ,acme-purple-light))))
   `(lsp-face-highlight-write                     ((t (:background ,acme-green-light))))

;;;;; magit
   `(magit-section-heading                        ((t (:foreground ,acme-cyan :background ,acme-blue-light
                                                                   :weight normal :underline t))))
   `(magit-section-highlight                      ((t (:background ,bg-alt))))
   `(magit-section-heading-selection              ((t (:background ,highlight))))
   `(magit-filename                               ((t (:foreground ,fg))))
   `(magit-hash                                   ((t (:foreground ,acme-yellow :weight normal))))
   `(magit-tag                                    ((t (:foreground ,acme-purple :weight normal))))
   `(magit-refname                                ((t (:foreground ,acme-purple :weight normal))))
   `(magit-head                                   ((t (:foreground ,acme-green :weight normal))))
   `(magit-branch-local                           ((t (:foreground ,acme-blue :background ,acme-blue-light
                                                                   :weight normal))))
   `(magit-branch-remote                          ((t (:foreground ,acme-green :background ,acme-green-light
                                                                   :weight normal))))
   `(magit-branch-current                         ((t (:foreground ,acme-cyan :background ,acme-cyan-light
                                                                   :weight normal
                                                                   :box (:line-width 1 :color ,acme-cyan)))))
   `(magit-diff-file-heading                      ((t (:foreground ,fg :weight normal))))
   `(magit-diff-file-heading-highlight            ((t (:background ,bg-alt))))
   `(magit-diff-file-heading-selection            ((t (:foreground ,acme-red :background ,highlight))))
   `(magit-diff-hunk-heading                      ((t (:foreground ,acme-blue :background ,acme-blue-light :weight normal :underline t))))
   `(magit-diff-hunk-heading-highlight            ((t (:background ,acme-cyan-light))))
   `(magit-diff-added                             ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(magit-diff-removed                           ((t (:foreground ,acme-red :background ,acme-red-light))))
   `(magit-diff-context                           ((t (:foreground ,fg-dark :background nil))))
   `(magit-diff-added-highlight                   ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(magit-diff-removed-highlight                 ((t (:foreground ,acme-red :background ,acme-red-light))))
   `(magit-diff-context-highlight                 ((t (:foreground ,fg-dark :background ,bg-alt))))
   `(magit-diffstat-added                         ((t (:foreground ,acme-green :background ,acme-green-light :weight normal))))
   `(magit-diffstat-removed                       ((t (:foreground ,acme-red :background ,acme-red-light :weight normal))))
   `(magit-log-author                             ((t (:foreground ,acme-blue :weight normal))))
   `(magit-log-date                               ((t (:foreground ,acme-purple :weight normal))))
   `(magit-log-graph                              ((t (:foreground ,acme-red :weight normal))))
   `(magit-blame-heading                          ((t (:foreground ,fg-dark :background ,bg-alt))))
   `(magit-blame-summary                          ((t (:foreground ,fg))))
   `(magit-blame-hash                             ((t (:foreground ,acme-yellow))))
   `(magit-blame-name                             ((t (:foreground ,acme-blue))))
   `(magit-blame-date                             ((t (:foreground ,acme-purple))))
   `(magit-section-secondary-heading              ((t (:foreground ,acme-cyan :weight bold))))
   `(magit-header-line                            ((t (:foreground ,acme-blue :weight bold))))
   `(magit-branch-upstream                        ((t (:foreground ,acme-purple))))
   `(magit-bookmark-local                         ((t (:foreground ,acme-green :weight bold))))
   `(magit-diff-lines-heading                     ((t (:foreground ,fg :background ,highlight))))
   `(magit-diff-lines-boundary                    ((t (:foreground ,fg :background ,highlight))))
   `(magit-process-ok                             ((t (:foreground ,acme-green :weight bold))))
   `(magit-process-ng                             ((t (:foreground ,acme-red :weight bold))))
   `(magit-reflog-commit                          ((t (:foreground ,acme-green))))
   `(magit-reflog-amend                           ((t (:foreground ,acme-purple))))
   `(magit-reflog-merge                           ((t (:foreground ,acme-green))))
   `(magit-reflog-checkout                        ((t (:foreground ,acme-blue))))
   `(magit-reflog-reset                           ((t (:foreground ,acme-red))))
   `(magit-reflog-rebase                          ((t (:foreground ,acme-purple))))
   `(magit-reflog-cherry-pick                     ((t (:foreground ,acme-green))))
   `(magit-reflog-remote                          ((t (:foreground ,acme-cyan))))
   `(magit-reflog-other                           ((t (:foreground ,acme-cyan))))
   `(magit-signature-good                         ((t (:foreground ,acme-green :weight bold))))
   `(magit-signature-bad                          ((t (:foreground ,acme-red :weight bold))))
   `(magit-signature-untrusted                    ((t (:foreground ,acme-yellow :weight bold))))
   `(magit-signature-expired                      ((t (:foreground ,acme-yellow :weight bold))))
   `(magit-signature-revoked                      ((t (:foreground ,acme-purple :weight bold))))
   `(magit-cherry-unmatched                       ((t (:foreground ,acme-cyan))))
   `(magit-cherry-equivalent                      ((t (:foreground ,acme-purple))))
   `(magit-sequence-pick                          ((t (:foreground ,fg))))
   `(magit-sequence-stop                          ((t (:foreground ,acme-green))))
   `(magit-sequence-part                          ((t (:foreground ,acme-yellow))))
   `(magit-sequence-head                          ((t (:foreground ,acme-blue))))
   `(magit-sequence-drop                          ((t (:foreground ,acme-red))))
   `(magit-sequence-done                          ((t (:foreground ,fg-dark))))
   `(magit-sequence-onto                          ((t (:foreground ,fg-dark))))

;;;;; transient
   `(transient-heading                            ((t (:foreground ,acme-blue :weight bold))))
   `(transient-key                                ((t (:foreground ,acme-red :weight bold))))
   `(transient-argument                           ((t (:foreground ,acme-green :weight bold))))
   `(transient-value                              ((t (:foreground ,acme-cyan))))
   `(transient-inactive-argument                  ((t (:foreground ,fg-alt))))
   `(transient-inactive-value                     ((t (:foreground ,fg-alt))))
   `(transient-unreachable                        ((t (:foreground ,fg-alt))))
   `(transient-unreachable-key                    ((t (:foreground ,fg-alt))))
   `(transient-enabled-suffix                     ((t (:foreground ,acme-green :background ,acme-green-light :weight bold))))
   `(transient-disabled-suffix                    ((t (:foreground ,acme-red :background ,acme-red-light :weight bold))))

;;;;; vc/log-view
   `(log-view-file                                ((t (:foreground ,acme-blue :weight bold))))
   `(log-view-message                             ((t (:foreground ,fg))))
   `(log-view-commit-body                         ((t (:foreground ,fg))))
   `(log-edit-summary                             ((t (:foreground ,acme-blue))))
   `(log-edit-header                              ((t (:foreground ,acme-purple))))
   `(vc-dir-header                                ((t (:foreground ,acme-blue :weight bold))))
   `(vc-dir-header-value                          ((t (:foreground ,acme-cyan))))
   `(vc-dir-directory                             ((t (:foreground ,acme-blue :weight bold))))
   `(vc-dir-file                                  ((t (:foreground ,fg))))
   `(vc-dir-mark-indicator                        ((t (:foreground ,acme-purple :weight bold))))
   `(vc-dir-status-edited                         ((t (:foreground ,acme-yellow))))
   `(vc-dir-status-up-to-date                     ((t (:foreground ,acme-green))))
   `(vc-dir-status-added                          ((t (:foreground ,acme-green :weight bold))))
   `(vc-dir-status-removed                        ((t (:foreground ,acme-red :weight bold))))
   `(vc-dir-status-conflict                       ((t (:foreground ,acme-red :weight bold :underline t))))
   `(vc-dir-status-ignored                        ((t (:foreground ,fg-alt))))
   `(vc-dir-status-unregistered                   ((t (:foreground ,acme-cyan))))
   `(vc-annotate-face-3F3FFF                      ((t (:foreground ,acme-blue :background ,bg))))
   `(vc-annotate-face-FF3F3F                      ((t (:foreground ,acme-red :background ,bg))))
   `(vc-annotate-face-3FFF3F                      ((t (:foreground ,acme-green :background ,bg))))
   `(vc-annotate-face-FFFF3F                      ((t (:foreground ,acme-yellow :background ,bg))))
   `(vc-annotate-face-3FFFFF                      ((t (:foreground ,acme-cyan :background ,bg))))
   `(vc-annotate-face-FF3FFF                      ((t (:foreground ,acme-purple :background ,bg))))

;;;;; paren-face
   `(parenthesis                                  ((t (:foreground "#CCCCB7"))))

;;;;; project-explorer
   `(pe/file-face                                 ((t (:foreground ,fg))))
   `(pe/directory-face                            ((t (:foreground ,acme-blue :weight normal))))

;;;;; rainbow-delimiters
   `(rainbow-delimiters-depth-1-face              ((t (:foreground ,acme-green))))
   `(rainbow-delimiters-depth-2-face              ((t (:foreground ,acme-blue))))
   `(rainbow-delimiters-depth-3-face              ((t (:foreground ,acme-red))))
   `(rainbow-delimiters-depth-4-face              ((t (:foreground ,acme-purple))))
   `(rainbow-delimiters-depth-5-face              ((t (:foreground ,acme-cyan))))
   `(rainbow-delimiters-depth-6-face              ((t (:foreground ,acme-yellow))))
   `(rainbow-delimiters-depth-7-face              ((t (:foreground ,acme-green))))
   `(rainbow-delimiters-depth-8-face              ((t (:foreground ,acme-blue))))
   `(rainbow-delimiters-depth-9-face              ((t (:foreground ,acme-red))))
   `(rainbow-delimiters-depth-10-face             ((t (:foreground ,acme-purple))))
   `(rainbow-delimiters-depth-11-face             ((t (:foreground ,acme-cyan))))
   `(rainbow-delimiters-depth-12-face             ((t (:foreground ,acme-yellow))))

;;;;; show-paren
   `(show-paren-mismatch                          ((t (:foreground ,acme-yellow :background ,acme-red :weight normal))))
   `(show-paren-match                             ((t (:foreground ,fg :background ,acme-cyan-light :weight normal))))

;;;;; mode-line/sml-mode-line
   `(mode-line                                    ((,class (:foreground ,fg :background ,acme-blue-light :box t))))
   `(mode-line-inactive                           ((t (:foreground ,fg :background ,bg-dark :box t))))
   `(mode-line-buffer-id                          ((t (:foreground ,fg :weight bold)))) ; associated buffer/file name
   `(mode-line-emphasis                           ((t (:foreground ,fg :slant italic))))
   `(mode-line-highlight                          ((t (:foreground ,acme-blue :box nil :weight bold))))
   `(sml/global                                   ((t (:foreground ,fg))))
   `(sml/modes                                    ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(sml/filename                                 ((t (:foreground ,acme-red))))
   `(sml/folder                                   ((t (:foreground ,fg))))
   `(sml/prefix                                   ((t (:foreground ,fg))))
   `(sml/read-only                                ((t (:foreground ,fg))))
   `(sml/modified                                 ((t (:foreground ,acme-red :weight normal))))
   `(sml/outside-modified                         ((t (:background ,acme-red :foreground ,acme-red-light :weight normal))))
   `(sml/line-number                              ((t (:foreground ,fg :weight normal))))
   `(sml/col-number                               ((t (:foreground ,fg :weight normal))))
   `(sml/vc                                       ((t (:foreground ,fg :weight normal))))
   `(sml/vc-edited                                ((t (:foreground ,acme-red :weight normal))))
   `(sml/git                                      ((t (:foreground ,fg :weight normal))))

;;;;; sh
   `(sh-heredoc-face                              ((t (:foreground ,acme-purple))))

;;;;; web-mode
   `(web-mode-builtin-face                        ((t (:inherit font-lock-builtin-face))))
   `(web-mode-comment-face                        ((t (:inherit font-lock-comment-face))))
   `(web-mode-constant-face                       ((t (:inherit font-lock-constant-face))))
   `(web-mode-doctype-face                        ((t (:inherit font-lock-comment-face))))
   `(web-mode-folded-face                         ((t (:underline t))))
   `(web-mode-function-name-face                  ((t (:foreground ,fg :weight normal))))
   `(web-mode-html-attr-name-face                 ((t (:foreground ,fg))))
   `(web-mode-html-attr-value-face                ((t (:inherit font-lock-string-face))))
   `(web-mode-html-tag-face                       ((t (:foreground ,acme-blue))))
   `(web-mode-keyword-face                        ((t (:inherit font-lock-keyword-face))))
   `(web-mode-preprocessor-face                   ((t (:inherit font-lock-preprocessor-face))))
   `(web-mode-string-face                         ((t (:inherit font-lock-string-face))))
   `(web-mode-type-face                           ((t (:inherit font-lock-type-face))))
   `(web-mode-variable-name-face                  ((t (:inherit font-lock-variable-name-face))))
   `(web-mode-server-background-face              ((t (:background ,acme-green-light))))
   `(web-mode-server-comment-face                 ((t (:inherit web-mode-comment-face))))
   `(web-mode-server-string-face                  ((t (:foreground ,acme-red))))
   `(web-mode-symbol-face                         ((t (:inherit font-lock-constant-face))))
   `(web-mode-warning-face                        ((t (:inherit font-lock-warning-face))))
   `(web-mode-whitespaces-face                    ((t (:background ,acme-red-light))))
   `(web-mode-block-face                          ((t (:background ,acme-green-light))))
   `(web-mode-current-element-highlight-face      ((t (:foreground ,fg :background ,acme-blue-light))))
   `(web-mode-json-key-face                       ((,class (:inherit font-lock-string-face))))
   `(web-mode-json-context-face                   ((,class (:inherit font-lock-string-face :bold t))))

;;;;; which-func-mode
   `(which-func                                   ((t (:foreground ,acme-purple :background ,acme-purple-light))))

;;;;; yascroll
   `(yascroll:thumb-text-area                     ((t (:background ,highlight))))
   `(yascroll:thumb-fringe                        ((t (:background ,bg :foreground ,bg
                                                                   :box (:line-width 1 :style released-button)))))

;;;;; Org
   `(org-level-1                                  ((t (:background ,acme-blue-light :foreground ,acme-blue :weight bold :overline t))))
   `(org-level-2                                  ((t (:background ,acme-blue-light :foreground ,acme-cyan :weight bold :overline t))))
   `(org-level-3                                  ((t (:background ,acme-blue-light :foreground ,acme-blue :weight bold :overline t))))
   `(org-level-4                                  ((t (:background ,acme-blue-light :foreground ,acme-cyan))))
   `(org-level-5                                  ((t (:background ,acme-blue-light :foreground ,acme-blue))))
   `(org-level-6                                  ((t (:background ,acme-blue-light :foreground ,acme-cyan))))
   `(org-level-7                                  ((t (:background ,acme-blue-light :foreground ,acme-blue))))
   `(org-level-8                                  ((t (:background ,acme-blue-light :foreground ,acme-cyan))))
   `(org-document-title                           ((t (:height 1.2 :foreground ,acme-blue :weight bold :underline t)))) ; #TITLE
   `(org-meta-line                                ((t (:foreground ,acme-green))))
   `(org-document-info                            ((t (:foreground ,acme-cyan :weight normal))))
   `(org-document-info-keyword                    ((t (:foreground ,acme-cyan))))
   `(org-todo                                     ((t (:foreground ,acme-yellow :background ,bg-alt :weight normal :box (:line-width 1 :style released-button)))))
   `(org-done                                     ((t (:foreground ,acme-green :background ,acme-green-light :weight normal :box (:style released-button)))))
   `(org-date                                     ((t (:foreground ,acme-purple))))
   `(org-table                                    ((t (:foreground ,acme-purple))))
   `(org-formula                                  ((t (:foreground ,acme-blue :background ,bg-alt))))
   `(org-code                                     ((t (:foreground ,acme-red :background ,bg-alt))))
   `(org-verbatim                                 ((t (:foreground ,fg :background ,bg-alt :underline t))))
   `(org-special-keyword                          ((t (:foreground ,acme-cyan))))
   `(org-agenda-date                              ((t (:foreground ,acme-cyan))))
   `(org-agenda-structure                         ((t (:foreground ,acme-purple))))
   `(org-block                                    ((t (:foreground ,fg :background ,bg-alt :extend t))))
   `(org-block-background                         ((t (:background ,bg-alt :extend t))))
   `(org-block-begin-line                         ((t (:foreground ,fg-alt :background ,bg-dark :italic t :extend t))))
   `(org-block-end-line                           ((t (:foreground ,fg-alt :background ,bg-dark :italic t :extend t))))
   `(org-link                                     ((t (:inherit link :underline t))))
   `(org-footnote                                 ((t (:foreground ,acme-cyan :underline t))))
   `(org-sexp-date                                ((t (:foreground ,acme-purple))))
   `(org-tag                                      ((t (:foreground ,acme-purple :weight normal))))
   `(org-checkbox                                 ((t (:foreground ,fg :weight bold))))
   `(org-ellipsis                                 ((t (:foreground ,fg-dark :underline nil))))
   `(org-hide                                     ((t (:foreground ,bg))))
   `(org-indent                                   ((t (:foreground ,bg :background ,bg))))
   `(org-headline-done                            ((t (:foreground ,fg-dark))))
   `(org-archived                                 ((t (:foreground ,fg-alt))))
   `(org-warning                                  ((t (:foreground ,acme-red :weight bold))))
   `(org-scheduled                                ((t (:foreground ,acme-green))))
   `(org-scheduled-today                          ((t (:foreground ,acme-blue :weight bold))))
   `(org-scheduled-previously                     ((t (:foreground ,acme-red))))
   `(org-upcoming-deadline                        ((t (:foreground ,acme-yellow))))
   `(org-deadline-announce                        ((t (:foreground ,acme-red))))
   `(org-time-grid                                ((t (:foreground ,fg-dark))))
   `(org-agenda-date-today                        ((t (:foreground ,acme-cyan :weight bold :underline t))))
   `(org-column                                   ((t (:background ,bg-alt))))
   `(org-column-title                             ((t (:background ,bg-dark :weight bold :underline t))))
   `(org-mode-line-clock                          ((t (:foreground ,fg))))
   `(org-mode-line-clock-overrun                  ((t (:foreground ,acme-red :background ,acme-red-light))))
   `(org-habit-ready-face                         ((t (:background ,acme-green-light))))
   `(org-habit-ready-future-face                  ((t (:background ,acme-green-light))))
   `(org-habit-alert-face                         ((t (:background ,acme-yellow-light))))
   `(org-habit-alert-future-face                  ((t (:background ,acme-yellow-light))))
   `(org-habit-clear-face                         ((t (:background ,acme-blue-light))))
   `(org-habit-clear-future-face                  ((t (:background ,acme-blue-light))))
   `(org-habit-overdue-face                       ((t (:background ,acme-red-light))))
   `(org-habit-overdue-future-face                ((t (:background ,acme-red-light))))
   `(org-ref-ref-face                             ((t (:underline t))))
   `(org-ref-label-face                           ((t (:underline t))))
   `(org-ref-cite-face                            ((t (:underline t))))
   `(org-ref-glossary-face                        ((t (:underline t))))
   `(org-ref-acronym-face                         ((t (:underline t))))

;;;;; org-modern
   `(org-modern-symbol                            ((t (:foreground ,fg))))
   `(org-modern-label                             ((t (:foreground ,fg :background ,bg-alt :box (:line-width 1 :color ,fg-light)))))
   `(org-modern-done                              ((t (:inherit org-modern-label :foreground ,acme-green :background ,acme-green-light))))
   `(org-modern-todo                              ((t (:inherit org-modern-label :foreground ,acme-yellow))))
   `(org-modern-tag                               ((t (:inherit org-modern-label :foreground ,acme-purple))))
   `(org-modern-date-active                       ((t (:inherit org-modern-label :foreground ,acme-purple))))
   `(org-modern-date-inactive                     ((t (:inherit org-modern-label :foreground ,fg-dark))))
   `(org-modern-priority                          ((t (:inherit org-modern-label :foreground ,acme-red))))

;;;;; outline
   `(outline-1                                    ((t (:foreground ,acme-blue :weight bold))))
   `(outline-2                                    ((t (:foreground ,acme-cyan :weight bold))))
   `(outline-3                                    ((t (:foreground ,acme-blue :weight bold))))
   `(outline-4                                    ((t (:foreground ,acme-cyan))))
   `(outline-5                                    ((t (:foreground ,acme-blue))))
   `(outline-6                                    ((t (:foreground ,acme-cyan))))
   `(outline-7                                    ((t (:foreground ,acme-blue))))
   `(outline-8                                    ((t (:foreground ,acme-cyan))))

;;;;; shr/eww
   `(shr-h1                                       ((t (:foreground ,acme-blue :weight bold :height 1.3))))
   `(shr-h2                                       ((t (:foreground ,acme-cyan :weight bold :height 1.2))))
   `(shr-h3                                       ((t (:foreground ,acme-blue :weight bold :height 1.1))))
   `(shr-h4                                       ((t (:foreground ,acme-cyan :weight bold))))
   `(shr-h5                                       ((t (:foreground ,acme-blue))))
   `(shr-h6                                       ((t (:foreground ,acme-cyan))))
   `(shr-code                                     ((t (:foreground ,acme-red :background ,bg-alt))))
   `(shr-link                                     ((t (:inherit link))))
   `(shr-selected-link                            ((t (:inherit link-visited))))

;;;;; origami
   `(origami-fold-replacement-face                ((t (:foreground ,acme-red :background ,acme-red-light
                                                                   :box (:line-width -1)))))

;;;;; git-gutter
   `(git-gutter:added                             ((t (:background ,acme-green-alt :foreground ,acme-green-alt :weight normal))))
   `(git-gutter:deleted                           ((t (:background ,acme-red :foreground ,acme-red :weight normal))))
   `(git-gutter:modified                          ((t (:background ,acme-yellow :foreground ,acme-yellow :weight normal))))
   `(git-gutter-fr:added                          ((t (:background ,acme-green-alt :foreground ,acme-green-alt :weight normal))))
   `(git-gutter-fr:deleted                        ((t (:background ,acme-red :foreground ,acme-red :weight normal))))
   `(git-gutter-fr:modified                       ((t (:background ,acme-yellow :foreground ,acme-yellow :weight normal))))

;;;;; diff-hl
   `(diff-hl-insert                               ((t (:background ,acme-green-alt :foreground ,acme-green-alt))))
   `(diff-hl-delete                               ((t (:background ,acme-red :foreground ,acme-red))))
   `(diff-hl-change                               ((t (:background ,acme-yellow :foreground ,acme-yellow))))

;;;;; mu4e, mail
   `(mu4e-header-highlight-face                   ((t (:background ,highlight))))
   `(mu4e-unread-face                             ((t (:foreground ,acme-blue :weight normal))))
   `(mu4e-flagged-face                            ((t (:foreground ,acme-red :background ,acme-red-light :weight normal))))
   `(mu4e-compose-separator-face                  ((t (:foreground ,acme-green))))
   `(mu4e-header-value-face                       ((t (:foreground ,fg))))
   `(message-header-name                          ((t (:foreground ,acme-purple :weight normal))))
   `(message-header-to                            ((t (:foreground ,acme-blue))))
   `(message-header-subject                       ((t (:foreground ,acme-blue))))
   `(message-header-other                         ((t (:foreground ,acme-blue))))
   `(message-cited-text                           ((t (:inherit font-lock-comment-face))))
   `(message-cited-text-1                         ((t (:foreground ,acme-green))))
   `(message-cited-text-2                         ((t (:foreground ,acme-blue))))
   `(message-cited-text-3                         ((t (:foreground ,acme-purple))))
   `(message-cited-text-4                         ((t (:foreground ,acme-yellow))))
   `(message-header-cc                            ((t (:foreground ,acme-blue))))
   `(message-header-newsgroups                    ((t (:foreground ,acme-blue))))
   `(message-header-xheader                       ((t (:foreground ,acme-cyan))))
   `(message-mml                                  ((t (:foreground ,acme-purple :weight bold))))
   `(message-separator                            ((t (:foreground ,acme-green))))
   `(mm-uu-extract                                ((t (:foreground ,fg :background ,bg-alt))))
   `(mu4e-replied-face                            ((t (:foreground ,fg-dark))))
   `(mu4e-trashed-face                            ((t (:foreground ,fg-alt :strike-through t))))
   `(mu4e-warning-face                            ((t (:foreground ,acme-red :weight bold))))
   `(mu4e-view-url-number-face                    ((t (:foreground ,acme-yellow))))
   `(mu4e-view-contact-face                       ((t (:foreground ,fg))))
   `(mu4e-view-header-key-face                    ((t (:inherit message-header-name))))
   `(mu4e-view-header-value-face                  ((t (:foreground ,acme-blue))))
   `(mu4e-view-link-face                          ((t (:inherit link))))
   `(mu4e-view-special-header-value-face          ((t (:foreground ,acme-cyan))))
   `(mu4e-cited-1-face                            ((t (:inherit message-cited-text-1))))
   `(mu4e-cited-2-face                            ((t (:inherit message-cited-text-2))))
   `(mu4e-cited-3-face                            ((t (:inherit message-cited-text-3))))
   `(mu4e-cited-4-face                            ((t (:inherit message-cited-text-4))))
   `(mu4e-cited-5-face                            ((t (:foreground ,acme-cyan))))
   `(mu4e-cited-6-face                            ((t (:foreground ,acme-red))))
   `(mu4e-cited-7-face                            ((t (:foreground ,fg-dark))))

;;;;; gnus
   `(gnus-group-mail-1                            ((t (:weight bold :inherit gnus-group-mail-1-empty))))
   `(gnus-group-mail-1-empty                      ((t (:inherit gnus-group-news-1-empty))))
   `(gnus-group-mail-2                            ((t (:weight bold :inherit gnus-group-mail-2-empty))))
   `(gnus-group-mail-2-empty                      ((t (:inherit gnus-group-news-2-empty))))
   `(gnus-group-mail-3                            ((t (:weight bold :inherit gnus-group-mail-3-empty))))
   `(gnus-group-mail-3-empty                      ((t (:inherit gnus-group-news-3-empty))))
   `(gnus-group-mail-low                          ((t (:weight bold :inherit gnus-group-mail-low-empty))))
   `(gnus-group-mail-low-empty                    ((t (:inherit gnus-group-news-low-empty))))
   `(gnus-group-news-1                            ((t (:weight bold :inherit gnus-group-news-1-empty))))
   `(gnus-group-news-2                            ((t (:weight bold :inherit gnus-group-news-2-empty))))
   `(gnus-group-news-3                            ((t (:weight bold :inherit gnus-group-news-3-empty))))
   `(gnus-group-news-4                            ((t (:weight bold :inherit gnus-group-news-4-empty))))
   `(gnus-group-news-5                            ((t (:weight bold :inherit gnus-group-news-5-empty))))
   `(gnus-group-news-6                            ((t (:weight bold :inherit gnus-group-news-6-empty))))
   `(gnus-group-news-low                          ((t (:weight bold :inherit gnus-group-news-low-empty))))
   `(gnus-group-news-1-empty                      ((t (:foreground ,acme-blue))))
   `(gnus-group-news-2-empty                      ((t (:foreground ,acme-cyan))))
   `(gnus-group-news-3-empty                      ((t (:foreground ,acme-green))))
   `(gnus-group-news-4-empty                      ((t (:foreground ,acme-purple))))
   `(gnus-group-news-5-empty                      ((t (:foreground ,acme-yellow))))
   `(gnus-group-news-6-empty                      ((t (:foreground ,acme-red))))
   `(gnus-group-news-low-empty                    ((t (:foreground ,fg-dark))))
   `(gnus-header-content                          ((t (:inherit message-header-other))))
   `(gnus-header-from                             ((t (:inherit message-header-other))))
   `(gnus-header-name                             ((t (:inherit message-header-name))))
   `(gnus-header-newsgroups                       ((t (:inherit message-header-other))))
   `(gnus-header-subject                          ((t (:inherit message-header-subject))))
   `(gnus-summary-cancelled                       ((t (:foreground ,acme-red :strike-through t))))
   `(gnus-summary-high-ancient                    ((t (:foreground ,fg-dark :weight bold))))
   `(gnus-summary-high-read                       ((t (:foreground ,acme-green :weight bold))))
   `(gnus-summary-high-ticked                     ((t (:foreground ,acme-red :weight bold))))
   `(gnus-summary-high-unread                     ((t (:foreground ,acme-blue :weight bold))))
   `(gnus-summary-low-ancient                     ((t (:foreground ,fg-dark))))
   `(gnus-summary-low-read                        ((t (:foreground ,acme-green))))
   `(gnus-summary-low-ticked                      ((t (:foreground ,acme-red))))
   `(gnus-summary-low-unread                      ((t (:foreground ,acme-blue))))
   `(gnus-summary-normal-ancient                  ((t (:foreground ,fg-dark))))
   `(gnus-summary-normal-read                     ((t (:foreground ,acme-green))))
   `(gnus-summary-normal-ticked                   ((t (:foreground ,acme-red))))
   `(gnus-summary-normal-unread                   ((t (:foreground ,acme-blue))))
   `(gnus-summary-selected                        ((t (:background ,highlight))))
   `(gnus-cite-1                                  ((t (:foreground ,acme-green))))
   `(gnus-cite-2                                  ((t (:foreground ,acme-blue))))
   `(gnus-cite-3                                  ((t (:foreground ,acme-purple))))
   `(gnus-cite-4                                  ((t (:foreground ,acme-yellow))))
   `(gnus-cite-5                                  ((t (:foreground ,acme-cyan))))
   `(gnus-cite-6                                  ((t (:foreground ,acme-red))))
   `(gnus-cite-7                                  ((t (:foreground ,acme-green))))
   `(gnus-cite-8                                  ((t (:foreground ,acme-blue))))
   `(gnus-cite-9                                  ((t (:foreground ,acme-purple))))
   `(gnus-cite-10                                 ((t (:foreground ,acme-yellow))))
   `(gnus-cite-11                                 ((t (:foreground ,acme-cyan))))
   `(gnus-signature                               ((t (:foreground ,acme-yellow))))
   `(gnus-x-face                                  ((t (:foreground ,fg :background ,bg))))

;;;;; notmuch
   `(notmuch-crypto-decryption                    ((t (:foreground ,acme-purple :background ,acme-purple-light))))
   `(notmuch-crypto-part-header                   ((t (:foreground ,acme-blue))))
   `(notmuch-crypto-signature-bad                 ((t (:foreground ,acme-red :background ,acme-red-light))))
   `(notmuch-crypto-signature-good                ((t (:foreground ,acme-green :background ,acme-green-light))))
   `(notmuch-crypto-signature-good-key            ((t (:foreground ,acme-yellow :background ,acme-yellow-light))))
   `(notmuch-crypto-signature-unknown             ((t (:foreground ,acme-red :background ,acme-red-light))))
   `(notmuch-hello-logo-background                ((t (:background ,bg))))
   `(notmuch-wash-cited-text                      ((t (:inherit message-cited-text))))
   `(notmuch-message-summary-face                 ((t (:background ,bg-alt :extend t))))
   `(notmuch-tag-face                             ((t (:foreground ,acme-purple))))
   `(notmuch-tag-unread                           ((t (:foreground ,acme-blue))))
   `(notmuch-tag-added                            ((t (:underline ,acme-green))))
   `(notmuch-tag-deleted                          ((t (:strike-through ,acme-red))))
   `(notmuch-tag-flagged                          ((t (:foreground ,acme-red))))
   `(notmuch-search-date                          ((t (:foreground ,acme-purple))))
   `(notmuch-search-count                         ((t (:foreground ,fg-dark))))
   `(notmuch-search-subject                       ((t (:foreground ,fg))))
   `(notmuch-search-matching-authors              ((t (:foreground ,acme-blue))))
   `(notmuch-search-non-matching-authors          ((t (:inherit shadow))))
   `(notmuch-search-flagged-face                  ((t (:foreground ,acme-red))))
   `(notmuch-search-unread-face                   ((t (:weight bold))))
   `(notmuch-tree-match-author-face               ((t (:foreground ,acme-blue))))
   `(notmuch-tree-match-date-face                 ((t (:foreground ,acme-purple))))
   `(notmuch-tree-match-tag-face                  ((t (:foreground ,acme-cyan))))
   `(notmuch-tree-no-match-face                   ((t (:inherit shadow))))

;;;;; term-mode (vterm too)
   `(term                                         ((,class (:foreground ,fg :background ,bg))))
   `(term-color-black                             ((,class (:foreground ,fg :background ,fg))))
   `(term-color-blue                              ((,class (:foreground ,acme-blue :background ,acme-blue))))
   `(term-color-red                               ((,class (:foreground ,acme-red :background ,acme-red))))
   `(term-color-green                             ((,class (:foreground ,acme-green :background ,acme-green))))
   `(term-color-yellow                            ((,class (:foreground ,acme-yellow :background ,acme-yellow))))
   `(term-color-magenta                           ((,class (:foreground ,acme-purple :background ,acme-purple))))
   `(term-color-cyan                              ((,class (:foreground ,acme-cyan :background ,acme-cyan))))
   `(term-color-white                             ((,class (:foreground ,fg :background ,fg))))
   `(term-default-fg-color                        ((t (:foreground ,fg))))
   `(term-default-bg-color                        ((t (:background ,bg))))

;;;;; ansi-color (Emacs 28+)
   `(ansi-color-black                             ((t (:foreground ,fg :background ,fg))))
   `(ansi-color-red                               ((t (:foreground ,acme-red :background ,acme-red))))
   `(ansi-color-green                             ((t (:foreground ,acme-green :background ,acme-green))))
   `(ansi-color-yellow                            ((t (:foreground ,acme-yellow :background ,acme-yellow))))
   `(ansi-color-blue                              ((t (:foreground ,acme-blue :background ,acme-blue))))
   `(ansi-color-magenta                           ((t (:foreground ,acme-purple :background ,acme-purple))))
   `(ansi-color-cyan                              ((t (:foreground ,acme-cyan :background ,acme-cyan))))
   `(ansi-color-white                             ((t (:foreground ,fg-light :background ,fg-light))))
   `(ansi-color-bright-black                      ((t (:foreground ,fg-dark :background ,fg-dark))))
   `(ansi-color-bright-red                        ((t (:foreground ,acme-red :background ,acme-red))))
   `(ansi-color-bright-green                      ((t (:foreground ,acme-green-alt :background ,acme-green-alt))))
   `(ansi-color-bright-yellow                     ((t (:foreground ,acme-yellow :background ,acme-yellow))))
   `(ansi-color-bright-blue                       ((t (:foreground ,acme-blue :background ,acme-blue))))
   `(ansi-color-bright-magenta                    ((t (:foreground ,acme-purple :background ,acme-purple))))
   `(ansi-color-bright-cyan                       ((t (:foreground ,acme-cyan :background ,acme-cyan))))
   `(ansi-color-bright-white                      ((t (:foreground ,bg-dark :background ,bg-dark))))

;;;;; eat
   `(eat-term-color-0                             ((t (:inherit ansi-color-black))))
   `(eat-term-color-1                             ((t (:inherit ansi-color-red))))
   `(eat-term-color-2                             ((t (:inherit ansi-color-green))))
   `(eat-term-color-3                             ((t (:inherit ansi-color-yellow))))
   `(eat-term-color-4                             ((t (:inherit ansi-color-blue))))
   `(eat-term-color-5                             ((t (:inherit ansi-color-magenta))))
   `(eat-term-color-6                             ((t (:inherit ansi-color-cyan))))
   `(eat-term-color-7                             ((t (:inherit ansi-color-white))))

;;;;; eshell
   `(eshell-prompt                                ((t (:foreground ,acme-blue :weight bold))))
   `(eshell-ls-archive                            ((t (:foreground ,acme-purple))))
   `(eshell-ls-backup                             ((t (:inherit shadow))))
   `(eshell-ls-clutter                            ((t (:inherit shadow))))
   `(eshell-ls-directory                          ((t (:foreground ,acme-blue :weight bold))))
   `(eshell-ls-executable                         ((t (:foreground ,acme-green))))
   `(eshell-ls-unreadable                         ((t (:foreground ,fg-dark))))
   `(eshell-ls-missing                            ((t (:inherit font-lock-warning-face))))
   `(eshell-ls-product                            ((t (:inherit font-lock-doc-face))))
   `(eshell-ls-special                            ((t (:foreground ,acme-yellow :weight bold))))
   `(eshell-ls-symlink                            ((t (:foreground ,acme-cyan))))

;;;;; fill-column-indicator
   `(fci-rule-color                               ((t (:foreground ,highlight-alt))))
   `(fill-column-indicator                        ((t (:foreground ,highlight-alt))))

;;;;; flycheck
   `(flycheck-error                               ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-red)))
                                                   (t (:foreground ,acme-red :underline t))))
   `(flycheck-warning                             ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-yellow)))
                                                   (t (:foreground ,acme-yellow :underline t))))
   `(flycheck-info                                ((((supports :underline (:style wave))) (:underline (:style wave :color ,acme-cyan)))
                                                   (t (:foreground ,acme-cyan :underline t))))
   `(flycheck-fringe-error                        ((t (:foreground ,acme-red))))
   `(flycheck-fringe-warning                      ((t (:foreground ,acme-yellow))))
   `(flycheck-fringe-info                         ((t (:foreground ,acme-cyan))))

;;;;; eglot
   `(eglot-highlight-symbol-face                  ((t (:background ,acme-blue-light :weight bold))))
   `(eglot-diagnostic-tag-unnecessary-face        ((t (:foreground ,fg-alt :underline t))))
   `(eglot-diagnostic-tag-deprecated-face         ((t (:foreground ,fg-alt :strike-through t))))

;;;;; which-key
   `(which-key-key-face                           ((t (:foreground ,acme-blue :weight bold))))
   `(which-key-separator-face                     ((t (:foreground ,fg-alt))))
   `(which-key-note-face                          ((t (:foreground ,fg-dark))))
   `(which-key-command-description-face           ((t (:foreground ,fg))))
   `(which-key-group-description-face             ((t (:foreground ,acme-purple))))

;;;;; helpful/deadgrep/deft/gptel
   `(helpful-heading                              ((t (:foreground ,acme-blue :weight bold :height 1.2))))
   `(deadgrep-filename-face                       ((t (:foreground ,acme-purple :weight bold))))
   `(deadgrep-match-face                          ((t (:inherit match))))
   `(deft-title-face                              ((t (:foreground ,acme-blue :weight bold))))
   `(deft-summary-face                            ((t (:foreground ,fg-dark))))
   `(deft-filter-string-face                      ((t (:foreground ,acme-red :weight bold))))
   `(deft-time-face                               ((t (:foreground ,acme-purple))))
   `(deft-separator-face                          ((t (:foreground ,fg-alt))))
   `(gptel-pre-response-face                      ((t (:foreground ,fg-dark :slant italic))))
   `(gptel-post-response-face                     ((t (:foreground ,fg))))

;;;;; powerline/spaceline
   `(powerline-active1                            ((t (:foreground ,fg :background ,acme-cyan-light))))
   `(powerline-active2                            ((t (:foreground ,fg :background ,acme-blue-light))))
   `(powerline-inactive1                          ((t (:foreground ,fg-dark :background ,bg-alt))))
   `(powerline-inactive2                          ((t (:foreground ,fg-dark :background ,bg-dark))))
   `(spaceline-flycheck-error                     ((t (:foreground ,acme-red))))
   `(spaceline-flycheck-warning                   ((t (:foreground ,acme-yellow))))
   `(spaceline-flycheck-info                      ((t (:foreground ,acme-cyan))))

;;;;; slime/sly
   `(slime-repl-output-face                       ((t (:foreground ,acme-red))))
   `(slime-repl-inputed-output-face               ((t (:foreground ,acme-green))))
   `(slime-error-face                             ((t (:underline (:style wave :color ,acme-red)))))
   `(slime-warning-face                           ((t (:underline (:style wave :color ,acme-yellow)))))
   `(slime-style-warning-face                     ((t (:underline (:style wave :color ,acme-purple)))))
   `(slime-note-face                              ((t (:underline (:style wave :color ,acme-green)))))
   `(slime-highlight-face                         ((t (:inherit highlight))))
   `(sly-mrepl-prompt-face                        ((t (:foreground ,acme-blue :weight bold))))
   `(sly-mrepl-output-face                        ((t (:foreground ,acme-red))))
   `(sly-db-condition-face                        ((t (:foreground ,acme-red))))
   `(sly-db-restart-number-face                   ((t (:foreground ,fg-dark))))
   `(sly-db-frame-label-face                      ((t (:foreground ,fg-dark))))
   `(sly-apropos-label                            ((t (:foreground ,acme-purple))))
   `(sly-apropos-symbol                           ((t (:foreground ,acme-green))))
   `(sly-reader-conditional-face                  ((t (:foreground ,fg-dark))))
   `(sly-action-face                              ((t (:foreground ,acme-yellow :weight bold))))
   `(sly-error-face                               ((t (:underline (:style wave :color ,acme-red)))))
   `(sly-warning-face                             ((t (:underline (:style wave :color ,acme-yellow)))))
   `(sly-style-warning-face                       ((t (:underline (:style wave :color ,acme-purple)))))
   `(sly-note-face                                ((t (:underline (:style wave :color ,acme-green)))))
   `(sly-stickers-placed-face                     ((t (:background ,bg-alt))))
   `(sly-stickers-empty-face                      ((t (:background ,acme-red-light))))
   `(sly-stickers-exited-non-locally-face         ((t (:background ,acme-red-light :strike-through t))))
   `(sly-stickers-armed-face                      ((t (:background ,acme-blue-light))))
   `(sly-stickers-recordings-face                 ((t (:background ,acme-green-light))))

;;;;; nano
   `(nano-face-default                            ((t (:foreground ,fg :background ,bg))))
   `(nano-face-variable-pitch                     ((t (:foreground ,fg :background ,bg))))
   `(nano-face-strong                             ((t (:foreground ,fg :weight bold))))
   `(nano-face-subtle                             ((t (:background ,bg-alt))))
   `(nano-face-salient                            ((t (:foreground ,acme-blue))))
   `(nano-face-critical                           ((t (:foreground ,acme-red-light :background ,acme-red))))
   `(nano-face-header-default                     ((t (:foreground ,fg :background ,acme-blue-light))))
   `(nano-face-header-strong                      ((t (:foreground ,fg :background ,acme-blue-light :weight bold))))
   `(nano-face-header-filler                      ((t (:foreground ,fg :background ,acme-blue-light))))
   `(nano-face-header-separator                   ((t (:background ,bg))))
   `(nano-face-header-subtle                      ((t (:foreground ,fg-dark :background ,bg-dark))))
   `(nano-face-header-faded                       ((t (:foreground ,bg :background ,fg-dark))))
   `(nano-face-header-popout                      ((t (:foreground ,fg :background ,highlight))))
   `(nano-face-header-highlight                   ((t (:foreground ,fg :background ,acme-cyan-light))))
   `(nano-face-header-salient                     ((t (:foreground ,bg :background ,acme-blue))))
   `(nano-face-header-critical                    ((t (:foreground ,acme-red-light :background ,acme-red))))
   `(nano-face-tag-default                        ((t (:height 0.85 :foreground ,fg :background ,bg-alt))))
   `(nano-face-tag-strong                         ((t (:height 0.85 :foreground ,fg :background ,bg-alt :weight bold))))
   `(nano-face-tag-faded                          ((t (:height 0.85 :foreground ,bg :background ,fg-dark))))
   `(nano-face-tag-popout                         ((t (:height 0.85 :foreground ,fg :background ,highlight))))
   `(nano-face-tag-salient                        ((t (:height 0.85 :foreground ,bg :background ,acme-blue))))
   `(nano-face-tag-critical                       ((t (:height 0.85 :foreground ,acme-red-light :background ,acme-red))))))

;;;###autoload
(when (and (boundp 'custom-theme-load-path) load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'acme)
(provide 'acme-theme)

;;; acme-theme.el ends here
