;; SonicCross guild entry point.
;;
;; Loads the (scripts torchgen) module installed by dev-build/soniccross
;; and forwards every argument to its main. `guile -e main` would not
;; forward "$@", so a wrapper file is needed.
(use-modules (scripts torchgen))

(exit (apply main (cdr (command-line))))
