(define-module (du features nonguix)
  #:use-module (rde features)
  #:use-module (guix gexp)
  #:use-module (gnu services)
  #:use-module (gnu services base))

;; thank you, @abcdw - https://github.com/abcdw/nonrde/blob/main/src/configs.scm

(define nonguix-pub (local-file "../files/keys/nonguix-key.pub"))
(define guix-moe-pub (local-file "../files/keys/guix-moe-key.pub"))

(define-public (feature-nonguix-substitutes)
  (define (get-system-services _)
    (list
     (simple-service
      'nonguix-substitutes
      guix-service-type
      (guix-extension
       (substitute-urls (list "https://ci.guix.moe"
                              "https://substitutes.nonguix.org"))
       (authorized-keys (list nonguix-pub guix-moe-pub))))))

  (feature
   (name 'nonguix-substitutes)
   (system-services-getter get-system-services)))
