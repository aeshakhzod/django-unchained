;;; rde --- Reproducible development environment.
;;;
;;; SPDX-FileCopyrightText: 2024, 2025, 2026 Andrew Tropin <andrew@trop.in>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (du env guix channels)
  #:use-module ((rde env guix channels) #:prefix rde:)
  #:use-module (guix channels)
  #:export (core-channels)
)
(define core-channels
  (cons*
   (channel
    (name 'nonguix)
    (url "https://gitlab.com/nonguix/nonguix")
    (branch "master")
    (commit
     "c241d19ff840dc75556f722b231760d119b6adea")
    (introduction
     (make-channel-introduction
      "897c1a470da759236cc11798f4e0a5f7d4d59fbc"
      (openpgp-fingerprint
       "2A39 3FFF 68F4 EF7A 3D29  12AF 6F51 20A0 22FB B2D5"))))
   (channel
    (name 'rde)
    (url "https://git.sr.ht/~abcdw/rde")
    (branch "master")
    (commit
     "9300ace7add0bf6d83f5aab651eed474b6be8bbd")
    (introduction
     (make-channel-introduction
      "9300ace7add0bf6d83f5aab651eed474b6be8bbd"
      (openpgp-fingerprint
       "2841 9AC6 5038 7440 C7E9  2FFA 2208 D209 58C1 DEB0"))))
   ;; (channel
   ;;  (name 'nonrde)
   ;;  (url "https://github.com/abcdw/nonrde")
   ;;  (branch "main")
   ;;  (commit
   ;;   "f6293a97ef136e516d9de9e036501fba402a7cca")
   ;;  (introduction
   ;;   (make-channel-introduction
   ;;    "5e72307b1e2b6a18008666aef9173d0645866fa6"
   ;;    (openpgp-fingerprint
   ;;     "2841 9AC6 5038 7440 C7E9  2FFA 2208 D209 58C1 DEB0"))))
   rde:core-channels))

core-channels
