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

(setq doom-theme 'doom-old-hope)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/Documentos/MyOrg/")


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

(with-eval-after-load 'doom-themes
  (doom-themes-treemacs-config))

(add-hook! reason-mode
  (add-hook 'before-save-hook #'refmt-before-save nil t))

(add-hook!
 js2-mode 'prettier-js-mode
 (add-hook 'before-save-hook #'refmt-before-save nil t))

(add-to-list 'initial-frame-alist '(fullscreen . maximized))

;; Task and time tracking

(use-package! org-fancy-priorities
  :hook (org-mode . org-fancy-priorities-mode)
  :config
  (setq org-fancy-priorities-list '("HiGH" "MEDIUM" "LOW")))

(after! org
  (setq org-hide-leading-stars t)
  (add-to-list 'org-modules 'org-habit)
  (setq org-log-done 'time)
  (add-hook 'org-mode-hook 'org-indent-mode)
  (setq org-agenda-skip-scheduled-if-done t
	org-priority-faces '((?A :foreground "#ff3e30")
			     (?B :foreground "#ffaa00")
			     (?C :foreground "#f1ff30"))
	org-directory "~/Documentos/MyOrg/"
	org-agenda-files "~/Documentos/MyOrg/my_agenda.org")

  (setq org-capture-templates
        '(("t" "Tasks" entry (file+headline "~/Documentos/MyOrg/my_tasks.org" "Tasks")
           "* Tasks\n ** PROJ WriteHere\n *** TODO %?\n  %i\n  %a")

	  ("m" "Meetings" entry (file+headline "~/Documentos/MyOrg/my_meetings.org" "Meetings")
           "* MEETINGS\n\n ** MEETING Write Here The Metting Context\n %?\n  %i\n  %a")

	  ("n" "Global Notes" entry (file+olp+datetree "~/Documentos/MyOrg/my_notes.org" "Notes")
           "* %?\nEntered on %U\n  %i\n  %a")

          ("j" "Journal" entry (file+olp+datetree "~/Documentos/MyOrg/my_journal.org")
           "* %?\nEntered on %U\n  %i\n  %a")
	  ))

  (setq org-todo-keywords
        '((sequence "TODO(t)" "MEETING(m)" "PROJ(p)" "IDEA(a)" "CHECK(h)" "INPROGRESS(i)" "FEATURE(f)" "ONHOLD(o)" "BUG(b)" "|" "DONE(d)" "CANCELED(c)" "FIXED(x)")))

  (setq org-todo-keyword-faces
        '(("TODO"      :inherit (org-todo region) :foreground "#A3BE8C" :weight bold)
	  ("MEETING"      :inherit (org-todo region) :foreground "#fbff00" :weight bold)
	  ("PROJ"      :inherit (org-todo region) :foreground "#00ff73" :weight bold)
	  ("FEATURE"      :inherit (org-todo region) :foreground "#88C0D0" :weight bold)
          ("BUG"      :inherit (org-todo region) :foreground "#e3a01b" :weight bold)
	  ("CHECK"     :inherit (org-todo region) :foreground "#ffffff" :weight bold)
	  ("DONE"     :inherit (org-todo region) :foreground "#35c932" :weight bold)
	  ("FIXED"     :inherit (org-todo region) :foreground "#58b056" :weight bold)
	  ("CANCELED"     :inherit (org-todo region) :foreground "#de3cd3" :weight bold)
	  ("IDEA"      :inherit (org-todo region) :foreground "#f7c052" :weight bold)
	  ("ONHOLD"      :inherit (org-todo region) :foreground "#d9d145" :weight bold)
	  ("INPROGRESS"      :inherit (org-todo region) :foreground "#5be3c5" :weight bold))))

(setq org-roam-directory "~/Documentos/MyOrg")
(setq deft-directory "~/Documentos/MyOrg"
      deft-extensions '("org" "txt")
      deft-recursive t)

(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

;; Custom messages and menu

(setq fancy-splash-image "~/Documentos/MyOrg/myide_logo.jpeg")

(defconst my-dashboard-phrases
  '("Welcome back, hacker."
    "What is real? How do you define 'real'?"
    "I'm trying to free your mind, Neo. But I can only show you the door. You're the one that has to walk through it."
    "There is no spoon."
    "Remember... all I'm offering is the truth. Nothing more."
    "What if I told you... everything you know is a lie?"
    "Dodge this."
    "Free your mind."
    "The matrix cannot tell you who you are."
    "The Matrix is a system, Neo. That system is our enemy..."
    "Choice is an illusion created between those with power and those without."
    "You need to enjoy the chaos..."
    "Code. Break. Learn. Repeat."
    "The terminal awaits you. Welcome back..."))

(defun my-dashboard-banner ()
  (+dashboard-insert
   "\n"
   (nth (random (length my-dashboard-phrases))
        my-dashboard-phrases)))

(setq +dashboard-functions '(+dashboard-widget-banner my-dashboard-banner))

(setq +dashboard-anchor '(center . center))
(setq frame-title-format "MyIDE V12.0-26")

;; Docker configuration

(use-package! docker
  :ensure t
  :bind ("C-c d" . docker))

;; Devdocs Local Documentation
(global-set-key (kbd "C-c D") 'devdocs-lookup)

;; Restclient package for Org Mode!
(require 'restclient)
(org-babel-do-load-languages
 'org-babel-load-languages
 '((restclient . t)))


;; Dirvish Configuration (Like MC)

(use-package! dirvish
  :init
  (dirvish-override-dired-mode)

  :config
  ;; Nice defaults
  (setq dirvish-attributes
        '(vc-state subtree-state all-the-icons
          file-time file-size collapse))

  ;; Open dirs in same buffer
  (setq dired-kill-when-opening-new-dired-buffer t)

  ;; Copy/move between split panes like MC
  (setq dired-dwim-target t)

  ;; Reuse buffers
  (setq dirvish-reuse-session t)
  
  ;; Use V-Split
  (setq split-width-threshold 0)

  ;; Quick access bookmarks
  (setq dirvish-quick-access-entries
        '(("d" "~/Transferências/"               "Downloads")
          ("p" "~/Documentos/MyWork/MyProjects"                "My Projects")
	  ("h" "~/"               "Home")))

  ;; Evil-style navigation
  (map! :map dirvish-mode-map
        :n "h" #'dired-up-directory
        :n "l" #'dired-find-file
        :n "TAB" #'dirvish-subtree-toggle
        :n "q" #'quit-window))


;; copy/move between panes automatically

(after! dired
  (setq dired-dwim-target t))

;; 2 pane Dirvish

(defun dirvish-mc-pane ()
  (interactive)
  (delete-other-windows)
  (let ((left (read-directory-name "Left: "))
        (right (read-directory-name "Right: ")))
    (dired left)
    (split-window-right)
    (other-window 1)
    (dired right)))

;; Open Dirvish with leader key
(map! :leader
      :desc "Dirvish"
      "o d" #'dirvish-mc-pane)


(after! dirvish
  ;; disable preview system completely
  (setq dirvish-use-preview nil
        dirvish-preview-dispatchers nil)

  (setq dirvish-attributes nil) ;; optional cleanup
  
  (setq split-width-threshold 0
        split-height-threshold nil)
  (map! :map dirvish-mode-map
        :n "a" #'dirvish-quick-access)
  ;; Disable all previews
  (setq dirvish-preview-dispatchers nil))


;; Elfeed
(use-package elfeed
  :ensure t
  :config
  (setq elfeed-search-filter "@2-week-ago +unread")
  (setf url-queue-timeout 20)
  (setq elfeed-curl-max-connections 5)
  :bind (:map elfeed-search-mode-map
	      ("R" . elfeed-update)
	      ("Q" . elfeed-kill-buffer)))

(keymap-global-set "C-x w" #'elfeed)

(require 'elfeed)
(require 'elfeed-goodies)
(elfeed-goodies/setup)

;; Load elfeed-org
(require 'elfeed-org)

;; Initialize elfeed-org
;; This hooks up elfeed-org to read the configuration when elfeed
;; is started with =M-x elfeed=
(elfeed-org)

(add-hook! 'elfeed-search-mode-hook 'elfeed-update)

;; Configure Elfeed with org mode

(use-package! elfeed-org
  :ensure t
  :after elfeed
  :config
  (setq rmh-elfeed-org-files '("~/Documentos/MyOrg/elfeed.org")))

;; (with-eval-after-load 'elfeed (elfeed-org))

;; Emmet Mode Configuration

(add-hook 'sgml-mode-hook 'emmet-mode) ;; Auto-start on any markup modes
(add-hook 'css-mode-hook  'emmet-mode) ;; enable Emmet's css abbreviation.
(setq emmet-move-cursor-between-quotes t) ;; default nil

(map! :leader
      :desc "Emmet Expand"
      "e" #'emmet-expand-line)

(use-package! emmet-mode
  :bind (("C-c e" . emmet-expand-line)))

;;; ------------------------------------------------------
;;; Replace RegEXP or String
;;; ------------------------------------------------------

(map! :leader
      :desc "Replace REGEXP"
      "re" #'replace-regexp)

(map! :leader
      :desc "Replace String"
      "rs" #'replace-string)

;;; ------------------------------------------------------
;;; ORG SUPER AGENDA
;;; ------------------------------------------------------

(use-package! org-super-agenda
  :after org-agenda
  :config
  (org-super-agenda-mode))

(after! org-agenda
  ;; Cleaner agenda
  (setq org-agenda-start-with-log-mode nil
        org-agenda-span 1
        org-agenda-start-on-weekday nil
        org-agenda-window-setup 'current-window
        org-agenda-skip-deadline-if-done t
        org-agenda-skip-scheduled-if-done t
        org-agenda-block-separator nil
        org-agenda-compact-blocks t
        org-agenda-start-day nil
	org-agenda-sticky t
	org-agenda-prefix-format '((agenda . " %i %-12:c%?-12t% s")
                                   (todo   . " %i %-12:c")
                                   (tags   . " %i %-12:c")
                                   (search . " %i %-12:c")))

  ;; Time grid
  (setq org-agenda-use-time-grid t
        org-agenda-show-all-dates t
        org-agenda-time-grid
        '((daily today require-timed)
          (800 1000 1200 1400 1600 1800 2000)
          " ┄┄┄┄┄ "
          ""))

  ;; Vertical line to seperate the sections for better reading
  (setq org-super-agenda-separator
        (propertize
         "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
         'face
         'shadow))

  ;; Org itself adds another separator and it can look cluttered alongside
  (setq org-agenda-block-separator nil)

  ;; MAIN DASHBOARD
  (setq org-agenda-custom-commands
        '(("d" "Developer Dashboard"
           (;; DAILY AGENDA
            (agenda ""
                    ((org-agenda-span 1)
                     (org-super-agenda-groups

                      '((:name "🔥 Today"
                         :time-grid t
                         :date today
                         :scheduled today
                         :order 1)

                        (:name "⚠️ Overdue"
                         :deadline past
                         :order 3)

                        (:name "📅 Due Soon"
                         :deadline future
                         :order 4)

                        (:name "⏳ Upcoming"
                         :deadline future
			 :time-grid t
                         :order 5)
			))))

	    ;; -------------------------------------------------
	    ;; 🤝 MEETINGS (UPCOMING + PAST)
	    ;; -------------------------------------------------

	    (alltodo ""
		     ((org-agenda-overriding-header "\n\n🤝 MEETINGS QUEUE\n")

		      (org-super-agenda-groups
		       '((:name "🕐 Today Meetings"
			  :time-grid t
			  :and (:todo "MEETING"
				:scheduled today)
			  :order 1)

			 (:name "📅 Upcoming Meetings"
			  :and (:todo "MEETING"
				:scheduled future)
			  :order 2)

			 (:name "🗂 Last Meetings"
			  :and (:todo "MEETING"
				:scheduled past)
			  :order 3)
			 (:discard (:anything t))))))

            ;; TASK VIEW
            (alltodo ""
                     ((org-agenda-overriding-header "\n\n⚙️ WORK QUEUE\n")

                      (org-super-agenda-groups

                       '((:name "⚡ High Priority"
			  :priority<= "A"
			  :order 1)

			 (:name "🔥 In Progress"
                          :todo "INPROGRESS"
                          :order 2)

			 (:name "🎯 Quick Picks"
			  :effort< "0:15"
			  :order 3)

                         (:name "🐞 Bugs"
                          :todo "BUG"
                          :order 4)

                         (:name "✨ Features"
                          :todo "FEATURE"
                          :order 5)

                         (:name "📦 Projects"
                          :todo "PROJ"
                          :order 6)

                         (:name "📋 General Tasks"
                          :todo "TODO"
                          :order 7)

                         (:name "🧪 Needs Checking"
                          :todo "CHECK"
                          :order 8)

                         (:name "⏸ On Hold"
                          :todo "ONHOLD"
                          :order 9)

			 (:name "💡 My Ideas"
                          :todo "IDEA"
                          :order 10)

			 (:name "✅ Habits"
			  :habit t
			  :time-grid t
			  :order 11)

                         (:discard
                          (:todo "DONE"))

			 (:discard
                          (:todo "MEETING"))

                         (:discard
                          (:todo "CANCELED"))

                         (:discard
                          (:todo "FIXED"))))))

	    )))))

;;; ------------------------------------------------------
;;; OPTIONAL NICE-TO-HAVES
;;; ------------------------------------------------------

;;; Looks very good with Doom themes
(custom-set-faces!
  '(org-priority
    :foreground "#fa332f"
    :weight bold))

;; Better logging
(setq org-log-done 'time)

;; Save all org buffers automatically
(add-hook 'auto-save-hook 'org-save-all-org-buffers)


;;; ------------------------------------------------------
;;; ORG MODERN
;;; ------------------------------------------------------

(use-package! org-modern
  :hook
  (org-mode . org-modern-mode)
  (org-agenda-finalize . org-modern-agenda)

  :config
  ;; pretty tables
  (setq org-modern-table nil)

  ;; modern todo keywords
  (setq org-modern-todo t)

  ;; modern tags
  (setq org-modern-tag t)

  ;; modern priorities
  (setq org-modern-priority t)

  ;; star styling
  (setq org-modern-star 'replace)

  ;; folded ellipsis
  (setq org-ellipsis " ▾")

  ;; optional: nicer bullets
  (setq org-modern-list
        '((?- . "◄")
          (?* . "○")
          (?+ . "◇"))))


;;; ------------------------------------------------------
;;; Notifications on Org Mode
;;; ------------------------------------------------------

(use-package org-alert
  :after org
  :config
  (setq org-alert-interval 300) ; Check for alerts every 5 minutes
  (setq org-alert-notify-cutoff 10)
  (setq org-alert-notify-after-event-cutoff 5)
  (setq org-alert-notification-timeout 10) ; Dismiss notification after 10 seconds
  (setq alert-default-style 'notifications)
  (org-alert-enable))


;;; ------------------------------------------------------
;;; YASnippet Configurations
;;; ------------------------------------------------------


(use-package yasnippet
  :config
  (setq yas-snippet-dirs
        '("~/Documentos/MyOrg/snippets"
          ))
  (yas-global-mode 1))

;;; ------------------------------------------------------
;;; Intent Configurations
;;; ------------------------------------------------------

(use-package! highlight-indent-guides
  :hook (prog-mode . highlight-indent-guides-mode)
  :config
  (setq highlight-indent-guides-method 'character)
  (add-hook 'prog-mode-hook 'highlight-indent-guides-mode)

  ;; Disable automatic theme-based colors
  (setq highlight-indent-guides-auto-enabled nil)

  ;; Set your colors
  (custom-set-faces!
    '(highlight-indent-guides-odd-face
      :foreground "#3b4252")
    '(highlight-indent-guides-even-face
      :foreground "#434c5e")
    '(highlight-indent-guides-character-face
      :foreground "#616e88")))

;;; ------------------------------------------------------
;; Company completion + LSP Integration
;;; ------------------------------------------------------
;; (after! company
;;   (setq company-idle-delay 0.2
;;         company-tooltip-limit 10
;;         company-minimum-prefix-length 1
;;         company-tooltip-align-annotations t
;;         company-selection-wrap-around t
;;         company-show-quick-access t))

;;; ------------------------------------------------------
;; Corfu completion + LSP Integration
;;; ------------------------------------------------------

(after! corfu
  (setq corfu-auto t
        corfu-auto-delay 0.2
        corfu-auto-prefix 2
        corfu-cycle t
        corfu-preselect 'first
        corfu-quit-no-match 'separator
        corfu-preview-current nil
        corfu-count 10
        corfu-scroll-margin 2))

(after! lsp-mode
  (setq lsp-idle-delay 0.5
        lsp-enable-snippet t
        lsp-signature-auto-activate t
        lsp-headerline-breadcrumb-enable t
        lsp-completion-provider :capf))

;;; ------------------------------------------------------
;; Centaur Tabs
;;; ------------------------------------------------------
(use-package! centaur-tabs
  :config
  (setq centaur-tabs-style "slant"
        centaur-tabs-set-bar 'over
        centaur-tabs-set-modified-marker t
        centaur-tabs-set-close-button nil
        centaur-tabs-height 42
        centaur-tabs-modified-marker "*"
        centaur-tabs-cycle-scope 'tabs
        centaur-tabs-set-icons t
        centaur-tabs-gray-out-icons 'buffer
        centaur-tabs-icon-type 'all-the-icons)
  (centaur-tabs-mode 1)
  :bind
  (("C-<prior>" . centaur-tabs-backward)
   ("C-<next>"  . centaur-tabs-forward)
   ("C-S-<prior>" . centaur-tabs-move-current-tab-to-left)
   ("C-S-<next>" . centaur-tabs-move-current-tab-to-right)
   ))

(after! projectile
  (after! centaur-tabs
    (centaur-tabs-group-by-projectile-project)))

;;; ------------------------------------------------------
;; Dimmer Buffer
;;; ------------------------------------------------------

(use-package! dimmer
  :config
  (setq dimmer-fraction 0.3)
  (dimmer-mode 1))

;;; ------------------------------------------------------
;; Doom Modeline Bar
;;; ------------------------------------------------------
(use-package! doom-modeline
  :ensure t
  :init (doom-modeline-mode 1))

(after! doom-modeline
  (setq doom-modeline-height 25
        doom-modeline-bar-width 4
        doom-modeline-buffer-file-name-style 'auto
        doom-modeline-icon t
        doom-modeline-modal-icon nil
        doom-modeline-selection-info t
        doom-modeline-battery t
        doom-modeline-time t
        doom-modeline-major-mode-icon t))

;;; ------------------------------------------------------
;; My Custom Red Cursor
;;; ------------------------------------------------------
(blink-cursor-mode 1)
(setq blink-cursor-interval 0.5
      blink-cursor-blinks 0)

(after! evil
  (setq evil-normal-state-cursor  '(box "#ff3030")
        evil-insert-state-cursor  '(bar "#ff3030")
        evil-visual-state-cursor  '(box "#ff3030")
        evil-motion-state-cursor  '(box "#ff3030")
        evil-emacs-state-cursor   '(box "#ff3030")
        evil-replace-state-cursor '(hbar "#ff3030"))

  (setq evil-normal-state-tag
        (propertize " NORMAL " 'face '(:foreground "#ffffff" :background "#000000" :weight bold))
        evil-insert-state-tag
        (propertize " INSERT " 'face '(:foreground "#fffffff" :background "#7f1d1d" :weight bold))
        evil-visual-state-tag
        (propertize " VISUAL " 'face '(:foreground "#facc15" :background "#282c34" :weight bold))
        evil-motion-state-tag
        (propertize " MOTION " 'face '(:foreground "#000000" :background "#ff3030" :weight bold))
        evil-operator-state-tag
        (propertize " OPERATOR " 'face '(:foreground "#000000" :background "#ff3030" :weight bold))
        evil-emacs-state-tag
        (propertize " EMACS " 'face '(:foreground "#000000" :background "#ff3030" :weight bold))
        evil-replace-state-tag
        (propertize " REPLACE " 'face '(:foreground "#ffffff" :background "#6d28d9" :weight bold))))


;;; ------------------------------------------------------
;; Code Formatter Configuration
;;; ------------------------------------------------------
(after! apheleia
  ;; JavaScript and React
  (setf (alist-get 'js-mode apheleia-mode-alist) 'prettier-javascript)
  (setf (alist-get 'js-ts-mode apheleia-mode-alist) 'prettier-javascript)
  (setf (alist-get 'rjsx-mode apheleia-mode-alist) 'prettier-javascript)
  (setf (alist-get 'js-jsx-mode apheleia-mode-alist) 'prettier-javascript)

  ;; TypeScript and React with TypeScript
  (setf (alist-get 'typescript-mode apheleia-mode-alist) 'prettier-typescript)
  (setf (alist-get 'typescript-ts-mode apheleia-mode-alist) 'prettier-typescript)
  (setf (alist-get 'tsx-ts-mode apheleia-mode-alist) 'prettier-typescript)

  ;; Vue
  (setf (alist-get 'vue-mode apheleia-mode-alist) 'prettier)
  (setf (alist-get 'web-mode apheleia-mode-alist) 'prettier)

  ;; Go, Rust, Python, and Java
  (setf (alist-get 'go-mode apheleia-mode-alist) 'gofmt)
  (setf (alist-get 'go-ts-mode apheleia-mode-alist) 'gofmt)
  (setf (alist-get 'rust-mode apheleia-mode-alist) 'rustfmt)
  (setf (alist-get 'rustic-mode apheleia-mode-alist) 'rustfmt)
  (setf (alist-get 'rust-ts-mode apheleia-mode-alist) 'rustfmt)
  (setf (alist-get 'python-mode apheleia-mode-alist) 'black)
  (setf (alist-get 'python-ts-mode apheleia-mode-alist) 'black)
  (setf (alist-get 'java-mode apheleia-mode-alist) 'google-java-format)
  (setf (alist-get 'java-ts-mode apheleia-mode-alist) 'google-java-format)

  (apheleia-global-mode +1))

(let ((node-dir (expand-file-name "/opt/homebrew/bin")))
  (add-to-list 'exec-path node-dir)
  (setenv "PATH" (concat node-dir ":" (getenv "PATH"))))

(use-package! exec-path-from-shell
  :if (memq window-system '(mac ns x pgtk))
  :config
  (exec-path-from-shell-initialize))



;;; ------------------------------------------------------
;; Email Config
;;; ------------------------------------------------------

(after! mu4e
  (setq! mu4e-maildir (expand-file-name "~/.mail/work") ; the rest of the mu4e folders are RELATIVE to this one
         mu4e-get-mail-command "mbsync -a"
         mu4e-update-interval 300
         mu4e-index-update-in-background t
         mu4e-compose-signature-auto-include t
         mu4e-use-fancy-chars t
         mu4e-view-show-addresses t
         mu4e-view-show-images t
         mu4e-compose-format-flowed t

         sendmail-program (executable-find "msmtp")
         message-send-mail-function #'message-send-mail-with-sendmail
         message-sendmail-f-is-evil t
         smtpmail-stream-type 'plain
         smtpmail-auth-credentials (expand-file-name "~/.config/emacs/.authinfo.gpg")

         mu4e-change-filenames-when-moving t ;; http://pragmaticemacs.com/emacs/fixing-duplicate-uid-errors-when-using-mbsync-and-mu4e/
         mu4e-maildir-shortcuts
         '( ("/Inbox" . ?i)
            ("/Archive" . ?a)
            ("/Drafts" . ?d)
            ("/Deleted Items" . ?t)
            ("/Sent Items" . ?s))

         ;; Message Formatting and sending
         message-send-mail-function 'smtpmail-send-it
         message-signature-file "~/.config/emacs/.authinfo"
         message-citation-line-format "On %a %d %b %Y at %R, %f wrote:\n"
         message-citation-line-function 'message-insert-formatted-citation-line
         message-kill-buffer-on-exit t

         ;; Org mu4e
         org-mu4e-convert-to-html t
         ))

(set-email-account! "EMAIL"
                    '((user-mail-address      . "EMAIL")
                      (user-full-name         . "USER NAME")
                      (smtpmail-debug-info    . t)
                      (mu4e-drafts-folder     . "/Drafts")
                      (mu4e-refile-folder     . "/Archive")
                      (mu4e-sent-folder       . "/Sent Items")
                      (mu4e-trash-folder      . "/Deleted Items")
                      (mu4e-update-interval   . 500)
                      )
                    nil)

;;; ------------------------------------------------------
;; ORG Supertask Config
;;; ------------------------------------------------------

(use-package! org-supertask
  :load-path "~/MyEmacsPlugins/org-supertask"
  :commands (org-supertask org-supertask-quick-add org-supertask-new-task
                           org-supertask-new-meeting org-supertask-new-project
                           org-supertask-clock-out org-supertask-clock-report
                           org-supertask-add-file org-supertask-remove-file
                           org-supertask-export-todotxt)
  :init
  ;; Your files: see "Your files" below.  %Y is the current year, so
  ;; in January new entries go to "* Tasks 2027", created for you.
  (setq org-supertask-files
        '(("~/Documentos/MyOrg/my_tasks.org"
           :name "tasks"
           :inbox ("Tasks %Y" "Inbox")       ; tasks without a project
           :projects ("Tasks %Y"))           ; new projects
          ("~/Documentos/MyOrg/my_meetings.org"
           :name "meetings"
           :meetings ("Meetings %Y" "MEETINGS"))))
  (map! :leader
        :desc "SuperTask" "o s" #'org-supertask
        (:prefix ("j" . "supertask")
         :desc "Dashboard"     "j" #'org-supertask
         :desc "Quick add"     "a" #'org-supertask-quick-add
         :desc "New task"      "t" #'org-supertask-new-task
         :desc "New meeting"   "m" #'org-supertask-new-meeting
         :desc "New project"   "p" #'org-supertask-new-project
         :desc "Clock out"     "o" #'org-supertask-clock-out
         :desc "Clock report"  "r" #'org-supertask-clock-report
         :desc "Add a file"    "f" #'org-supertask-add-file)))

;;; ------------------------------------------------------
;; Projectile task runner
;; Namespace: SPC m
;;; ------------------------------------------------------

(map! :leader
      :prefix ("m" . "MyIDE")

      ;; Project
      :prefix ("mp" . "Project")
      "p" #'projectile-switch-project
      "f" #'projectile-find-file
      "x" #'projectile-run-task
      "c" #'projectile-compile-project
      "t" #'projectile-test-project

      ;; Run
      :prefix ("mr" . "Run")
      "r" #'compile
      "R" #'recompile

      ;; Diagnostics
      :prefix ("me" . "Errors")
      "n" #'flycheck-next-error
      "p" #'flycheck-previous-error
      "l" #'flycheck-list-errors

      ;; Search
      :prefix ("ms" . "Search")
      "s" #'consult-ripgrep
      "f" #'projectile-find-file
      "d" #'xref-find-definitions
      "r" #'xref-find-references
      "y" #'consult-lsp-symbols

      ;; Browser
      :prefix ("mb" . "Browser")
      "e" #'eww
      "u" #'browse-url

      ;; Terminal
      :prefix ("mt" . "Terminal")
      "t" #'vterm

      ;; Git
      :prefix ("mg" . "Git")
      "g" #'magit-status

      ;; Language
      :prefix ("ml" . "Language")
      "s" #'lsp
      "r" #'lsp-workspace-restart
      "d" #'lsp-describe-session
      "h" #'lsp-describe-thing-at-point)



;;; ------------------------------------------------------
;; Brave Incognito Search
;;; ------------------------------------------------------

(defcustom myide-brave-command "brave-browser"
  "Executable used to launch Brave."
  :type 'string
  :group 'external)

(defun myide-brave-incognito-search (query)
  "Search QUERY in a new Brave Incognito window."
  (interactive "sPrivate search: ")
  (unless (executable-find myide-brave-command)
    (user-error "Brave executable not found: %s"
                myide-brave-command))
  (let ((url
         (concat "https://www.google.com/search?q="
                 (url-hexify-string query))))
    (start-process
     "myide-brave-incognito"
     nil
     myide-brave-command
     "--incognito"
     "--new-window"
     url)))

(defun myide-brave-incognito-url ()
  "Open a URL in a new Brave Incognito window."
  (interactive)
  (let ((url (read-string "Private URL: " "https://")))
    (unless (executable-find myide-brave-command)
      (user-error "Brave executable not found"))
    (start-process
     "myide-brave-incognito"
     nil
     myide-brave-command
     "--incognito"
     "--new-window"
     url)))

(map! :leader
      :prefix ("mb" . "Browser")
      :desc "Private Brave search"
      "i" #'myide-brave-incognito-search
      :desc "Private Brave URL"
      "I" #'myide-brave-incognito-url)


;;; ---------------------------------------------------------
;; Central debugging configuration
;; Backend: DAP Mode
;; Languages: Python, JavaScript/TypeScript, Rust, Go, PHP, Java.
;;; ---------------------------------------------------------

;;; ---------------------------------------------------------
;; 1. General DAP configuration
;;; ---------------------------------------------------------

(use-package! dap-mode
  :defer t
  :config
  (require 'dap-python)
  (require 'dap-node)
  (require 'dap-dlv-go)
  (require 'dap-lldb)
  (require 'dap-php)
  (require 'dap-java)

  (setq dap-python-debugger 'debugpy)
  ;; Use DAP's standard debugging interface.
  (setq dap-auto-configure-features
        '(sessions locals controls))

  (dap-mode 1)
  ;; Preserve debug session output.
  (setq dap-print-io nil)
  ;; Avoid intrusive mouse tooltips by default.
  (dap-tooltip-mode -1)
  (dap-ui-mode 1))

;;; ---------------------------------------------------------
;; MyIDE debugger keybindings
;;; ---------------------------------------------------------

(map! :leader
      (:prefix ("d" . "Debugger")

       :desc "Start debugging"
       "d" #'dap-debug

       :desc "Debug last configuration"
       "l" #'dap-debug-last

       :desc "Debug recent configuration"
       "r" #'dap-debug-recent

       :desc "Edit debug configuration"
       "e" #'dap-debug-edit-template

       :desc "Toggle breakpoint"
       "b" #'dap-breakpoint-toggle

       :desc "Conditional breakpoint"
       "B" #'dap-breakpoint-condition

       :desc "Continue"
       "c" #'dap-continue

       :desc "Step over"
       "n" #'dap-next

       :desc "Step into"
       "i" #'dap-step-in

       :desc "Step out"
       "o" #'dap-step-out

       :desc "Disconnect"
       "q" #'dap-disconnect

       :desc "Inspect expression"
       "v" #'dap-eval-thing-at-point

       :desc "Evaluate expression"
       "E" #'dap-eval

       :desc "Show locals"
       "L" #'dap-ui-locals

       :desc "Show breakpoints"
       "B" #'dap-ui-breakpoints

       :desc "Show sessions"
       "S" #'dap-ui-sessions

       :desc "Show expressions"
       "W" #'dap-ui-expressions

       :desc "Open debug REPL"
       "R" #'dap-ui-repl))



;;; ------------------------------------------------------------
;; Password Manager
;;; ------------------------------------------------------------

(map! :leader
      :prefix ("m P" . "Password Manager")

      :desc "List password entries"
      "l" #'password-store-list

      :desc "Insert password entry"
      "i" #'password-store-insert

      :desc "Search password entries"
      "s" #'password-store-search

      :desc "Copy password"
      "c" #'password-store-copy

      :desc "Edit password entry"
      "e" #'password-store-edit

      :desc "Create password entry"
      "n" #'password-store-generate

      :desc "Delete password entry"
      "d" #'password-store-remove

      :desc "Generate password"
      "g" #'password-store-generate

      :desc "Rename password entry"
      "r" #'password-store-rename)

;;; ------------------------------------------------------------
;; Pomodoro Config
;;; ------------------------------------------------------------

(after! org-pomodoro
  (setq org-pomodoro-length 60
        org-pomodoro-short-break-length 10
        org-pomodoro-long-break-length 20
        org-pomodoro-long-break-frequency 2)

  (setq org-pomodoro-play-sounds t

        org-pomodoro-finished-sound (expand-file-name "~/Documents/MyOrg/achievement-bell.wav")
        org-pomodoro-short-break-sound (expand-file-name "~/Documents/MyOrg/arcade-score.wav")
        org-pomodoro-long-break-sound (expand-file-name "~/Documents/MyOrg/alert-bells.wav")

        org-pomodoro-finished-sound-p t
        org-pomodoro-short-break-sound-p t
        org-pomodoro-long-break-sound-p t))


(map! :leader
      :desc "Start/stop Pomodoro"
      "P" #'org-pomodoro)

(global-set-key (kbd "C-c C-p") #'org-pomodoro)
