;;; package --- Summary  -*- lexical-binding: t; -*-
;;; Commentary:
;; ---
;; ---  20241116
;; ---  last update 2026.11.01
;;; Code:


                                        ; 起動時のGC閾値を極限まで引き上げ
(setq gc-cons-threshold most-positive-fixnum)
(setq garbage-collection-messages nil)

;; 起動時のファイル名ハンドラを一時無効化（ファイル読み込みを高速化）(マジックファイルネーム)
(defvar my-file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)

;; 起動完了後に上記の2個の設定を元に戻す
;;(add-hook 'emacs-startup-hook
;;          (lambda ()
;;            ;; GC閾値を実用的なサイズ（例: 16MB〜32MB）に戻す
;;            (setq gc-cons-threshold (* 64 1024 1024))
;;            ;; ファイルハンドラを復元
;;            (setq file-name-handler-alist my-file-name-handler-alist)
;;            (message "Emacs ready in %s with %d GCs." (emacs-init-time) gcs-done)))

;; 起動完了後に上記の2個の設定を元に戻す
(add-hook 'emacs-startup-hook
          (lambda ()
            ;; GC閾値を実用的なサイズに戻す
            (setq gc-cons-threshold (* 64 1024 1024))
            ;; ファイルハンドラを安全に結合して復元
            (setq file-name-handler-alist
                  (delete-dups (append file-name-handler-alist my-file-name-handler-alist)))
            (message "Emacs ready in %s with %d GCs." (emacs-init-time) gcs-done)))

;; 起動時のGUIのちらつき防止（フレーム描画前に行うべき設定）スクリーンの色を先にThemeに合わせておく.
(setq frame-inhibit-implied-resize t)
(setq initial-frame-alist
      (append '((background-color . "#282a36")
                (foreground-color . "#f8f8f2"))
              initial-frame-alist))
(setq default-frame-alist
      (append '((background-color . "#282a36")
                (foreground-color . "#f8f8f2"))
              default-frame-alist))

;; 起動時の最初の画面表示を空にする設定
(setq inhibit-startup-message t)
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)

;; 起動時の見た目の設定
(scroll-bar-mode 1) ; スクロールバーはon
;;(toggle-scroll-bar nil)
(push '(tool-bar-lines . 0) default-frame-alist) ;起動時ツールバーをoff
(push '(menu-bar-lines . 0) default-frame-alist) ;起動時メニューバーをoff
;;メニューバーが必要な時もあるので用意しておく.
(global-set-key [f10] 'menu-bar-mode) ;上部のメニューバーをon/off
(global-set-key [f9] #'menu-bar-open) ;メニューバーにアクセスするKey-Bind

(setq create-lockfiles nil) ; ロックファイルを作らない.

;;(push '(fullscreen . maximized) default-frame-alist); 起動時にフルスクリーンにする設定
;; --- フレームの大きさと位置の設定 --- 
(setq initial-frame-alist
      (append (list '(width . 111) '(height . 68) '(top . 1) '(left . 995)) initial-frame-alist))
(setq default-frame-alist
      (append (list '(width . 100) '(height . 40) '(top . 10) '(left . 1)) default-frame-alist))
;; --- Windws の時は高さを調節のため push --- 
(when (eq system-type 'windows-nt) (push '(height . 60) initial-frame-alist))

;; ミニバッファの高さを1行に固定　自動調節を不可に設定
(setq resize-mini-windows nil)
;; 起動時に開く*scratch* を最もSimpleにする
(setq initial-major-mode 'fundamental-mode)

;;--- 背景の透過性を設定 ---
(add-to-list 'default-frame-alist '(alpha-background . 95))


;;--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---
;; MSYS2 のための設定
;;--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---
(when (eq system-type 'windows-nt)
  (let* ((msystem (getenv "MSYSTEM"))
         (msys-bin
          (cond
           ((equal msystem "UCRT64")  "C:/msys64/ucrt64/bin")
           ((equal msystem "CLANG64") "C:/msys64/clang64/bin"))))
    (when msys-bin
      (when (file-directory-p msys-bin)
        (add-to-list 'exec-path msys-bin)
        (setenv "PATH" (concat msys-bin path-separator (getenv "PATH")))))
    (let ((common-bin "C:/msys64/usr/bin"))
      (when (file-directory-p common-bin)
        (add-to-list 'exec-path common-bin)
        (setenv "PATH" (concat common-bin path-separator (getenv "PATH"))))))

  ;;--- GnuPG(GPG)の場所を明示する必要がある時 Windows11で読み込み出来ない時 --- 
  ;;(setq package-gnupghome-dir "/c/msys64/home/KIKUNAN/.config/emacs/elpa/gnupg")
  (setq package-gnupghome-dir (expand-file-name ".config/emacs/elpa/gnupg" "~"))
  ;;通常は　(setq package-gnupghome-dir "~/.emacs.d/elpa/gnupg")などになる
  )

(provide 'early-init)
;;; early-init.el ends here
