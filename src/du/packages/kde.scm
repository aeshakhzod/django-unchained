(define-module (du packages kde)
  #:use-module (guix packages)
  #:use-module (guix licenses)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix utils)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages kde-frameworks)
  #:use-module (gnu packages kde-plasma)
  #:use-module (gnu packages qt)
  #:use-module (gnu packages python))

(define (kde-stable-frameworks name version)
  (string-append
   "mirror://kde/stable/frameworks/"
   (version-major+minor version) "/"
   name "-" version ".tar.xz"))

(define-public extra-cmake-modules-6.30.0
  (package
   (inherit extra-cmake-modules)
   (name "extra-cmake-modules")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0vkz48pv3rkv44gg3crvqjca5x144hnr9wpbz8lp7bhdjgzzgj92"))))))

(define-public kconfig-6.30.0
  (package
   (inherit kconfig)
   (name "kconfig")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0vpmb6axxk8phk3hksx8j9kksdlfjim28jrd414nhwfd4k1vm60f"))))
   (native-inputs
    (modify-inputs (package-native-inputs kconfig)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kirigami-6.30.0
  (package
   (inherit kirigami)
   (name "kirigami")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1y4m5hrqgy63qdi0r5jzskjdn4l7p55w7whcdh4c23f2b7ji3s3d"))))
   (native-inputs
    (modify-inputs (package-native-inputs kirigami)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kpackage-6.30.0
  (package
   (inherit kpackage)
   (name "kpackage")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "069hyc6fsx864b9jdp475g5b5wpqw94d441fcmilkwjkqpq9m4sq"))))
   (native-inputs
    (list extra-cmake-modules-6.30.0
          python))
   (propagated-inputs (list kcoreaddons-6.30.0))
   (inputs
    (list karchive-6.30.0
          kconfig-6.30.0
          kdoctools
          ki18n-6.30.0
          qtbase))))

(define-public karchive-6.30.0
  (package
   (inherit karchive)
   (name "karchive")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1qlq3vr4cssi549h25fb2822p58if3pzfy0f27iyrli9wj8rvy2c"))))
   (native-inputs
    (modify-inputs (package-native-inputs karchive)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public ki18n-6.30.0
  (package
   (inherit ki18n)
   (name "ki18n")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1gb3snz1ws4233mwlxavngpc71yv8rvzhjq91f0nig5ki6pwigyz"))))
   (native-inputs
    (modify-inputs (package-native-inputs ki18n)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kcoreaddons-6.30.0
  (package
   (inherit kcoreaddons)
   (name "kcoreaddons")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0jxwi4zjm3xzmkzkyycrpw358d61d3s451zzdh1s5z5hpqazws6c"))))
   (native-inputs
    (modify-inputs (package-native-inputs kcoreaddons)
                   (prepend
                    extra-cmake-modules-6.30.0
                    python)))
   (inputs
    (modify-inputs (package-inputs kcoreaddons)
                   (append
                    `(,util-linux "lib")  ; libmount
                    eudev)))))

(define-public ksvg-6.30.0
  (package
   (inherit ksvg)
   (name "ksvg")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "14gba5xk0m1rfzp2jc248g95qnqhiag16zlp0frvz25akd7blykv"))))
   (native-inputs
    (modify-inputs (package-native-inputs ksvg)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs ksvg)
                   (prepend
                    kirigami-6.30.0
                    kguiaddons-6.30.0
                    kcoreaddons-6.30.0
                    kcolorscheme-6.30.0
                    karchive-6.30.0)))))

(define-public kguiaddons-6.30.0
  (package
   (inherit kguiaddons)
   (name "kguiaddons")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0bd653h0smzcklxbpppdqgyp8wv952cyn9c08brj6phwili69279"))))
   (native-inputs
    (modify-inputs (package-native-inputs kguiaddons)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kcolorscheme-6.30.0
  (package
   (inherit kcolorscheme)
   (name "kcolorscheme")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1l4hi24ks5zqc8ddm27kxibhm818mzc4sk3mfz3p9m3wwj18w4m4"))))
   (native-inputs
    (modify-inputs (package-native-inputs kcolorscheme)
                   (prepend
                    extra-cmake-modules-6.30.0
                    python)))
   (inputs
    (modify-inputs (package-inputs kcolorscheme)
                   (prepend
                    kguiaddons-6.30.0
                    ki18n-6.30.0)))
   (propagated-inputs (list kconfig-6.30.0))))

(define-public knotifications-6.30.0
  (package
   (inherit knotifications)
   (name "knotifications")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1kvpyn0bfnhm1s5jr5x9i7n5d732pymcz75v102dmai61dbm1b89"))))
   (native-inputs
    (modify-inputs (package-native-inputs knotifications)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs knotifications)
                   (prepend
                    kconfig-6.30.0)))))

(define-public kwindowsystem-6.30.0
  (package
   (inherit kwindowsystem)
   (name "kwindowsystem")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1jhj5shkbmf4klhf7aw1nh5vnvibpvi2g79r0ncv2iklhwdm16k3"))))
   (native-inputs
    (modify-inputs (package-native-inputs kwindowsystem)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kio-6.30.0
  (package
   (inherit kio)
   (name "kio")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1ch4kjgy0d3n9mdj9vjqkq7xj7gmhc859rjyw2lnfyrlg14bv761"))))
   (propagated-inputs
    (modify-inputs (package-propagated-inputs kio)
                   (prepend
                    kbookmarks-6.30.0
                    kconfig-6.30.0
                    kcompletion-6.30.0
                    kcoreaddons-6.30.0
                    kcolorscheme-6.30.0
                    kitemviews-6.30.0
                    kjobwidgets-6.30.0
                    kservice-6.30.0
                    kwidgetsaddons-6.30.0
                    kwindowsystem-6.30.0
                    solid-6.30.0)))
   (native-inputs
    (modify-inputs (package-native-inputs kio)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kio)
                   (prepend
                    karchive-6.30.0
                    kauth-6.30.0
                    kcodecs-6.30.0
                    kconfigwidgets-6.30.0
                    kcrash-6.30.0
                    kdbusaddons-6.30.0
                    kguiaddons-6.30.0
                    kiconthemes-6.30.0
                    ki18n-6.30.0
                    kwallet-6.30.0)))))

(define-public kservice-6.30.0
  (package
   (inherit kservice)
   (name "kservice")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0mqnpimgwizv6dparp3w2phk2xw1cd54iqwk9kdbykny9r864c76"))))
   (propagated-inputs
    (modify-inputs (package-propagated-inputs kservice)
                   (prepend
                    kconfig-6.30.0
                    kcoreaddons-6.30.0)))
   (native-inputs
    (modify-inputs (package-native-inputs kservice)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kservice)
                   (prepend
                    ki18n-6.30.0)))))

(define-public solid-6.30.0
  (package
   (inherit solid)
   (name "solid")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0kn7y80rgdkp09w1sw2cy7ixxwjn56pjay09a6wi4zmq4sgxrgxx"))))
   (native-inputs
    (modify-inputs (package-native-inputs solid)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kcrash-6.30.0
  (package
   (inherit kcrash)
   (name "kcrash")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0jagrpidkxnykyvlza4nhl3a75m3b58fzca8kh8h45cy61184zxi"))))
   (native-inputs
    (modify-inputs (package-native-inputs kcrash)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kcrash)
                   (prepend
                    kcoreaddons-6.30.0)))))

(define-public kbookmarks-6.30.0
  (package
   (inherit kbookmarks)
   (name "kbookmarks")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1i3pbr3h0znhn0cmf5jsg79bvyqgsbvs35jylsh1vm99k7q200b8"))))
   (propagated-inputs (list
                       kwidgetsaddons-6.30.0))
   (native-inputs
    (modify-inputs (package-native-inputs kbookmarks)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kbookmarks)
                   (prepend
                    kconfig-6.30.0
                    kcoreaddons-6.30.0)))))

(define-public kwidgetsaddons-6.30.0
  (package
   (inherit kwidgetsaddons)
   (name "kwidgetsaddons")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "18z0wgg23n95jmdyg87i69r9yxvipc1iq2hjc9ssm337b31364xb"))))
   (native-inputs
    (modify-inputs (package-native-inputs kwidgetsaddons)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kcompletion-6.30.0
  (package
   (inherit kcompletion)
   (name "kcompletion")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0n5x34fbll0nvfrz28rhkxsnpv9j9k518mn4b41q6fx5ki19rbcn"))))
   (native-inputs
    (modify-inputs (package-native-inputs kcompletion)
                   (prepend
                    extra-cmake-modules-6.30.0)))

   (inputs
    (modify-inputs (package-inputs kcompletion)
                   (prepend
                    kcodecs-6.30.0
                    kconfig-6.30.0
                    kwidgetsaddons-6.30.0)))))

(define-public kcodecs-6.30.0
  (package
   (inherit kcodecs)
   (name "kcodecs")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0l1lrc08y4ps5qx754syrrqrdmf093cdyg66s64kgdrp6bzpjb54"))))
   (native-inputs
    (modify-inputs (package-native-inputs kcodecs)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kiconthemes-6.30.0
  (package
   (inherit kiconthemes)
   (name "kiconthemes")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0kbgvbipwz8wl6b7kcj7zfw8ndgxac89zmwc2qspy20f7n189in0"))))
   (native-inputs
    (modify-inputs (package-native-inputs kiconthemes)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kiconthemes)
                   (prepend
                    karchive-6.30.0
                    ki18n-6.30.0
                    kwidgetsaddons-6.30.0
                    kcolorscheme-6.30.0
                    breeze-icons-6.30.0)))))

(define-public breeze-icons-6.30.0
  (package
   (inherit breeze-icons)
   (name "breeze-icons")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1rpbfc8mzvy8dk4yrr01yasqrcrvw88f01dkaybzqf0qg4cnr1lk"))))
   (native-inputs
    (modify-inputs (package-native-inputs breeze-icons)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kitemviews-6.30.0
  (package
   (inherit kitemviews)
   (name "kitemviews")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0ly195p63yqc77si9bvp86pqkgk6g0lk7kn4i15j3l2xrjqg4lll"))))
   (native-inputs
    (modify-inputs (package-native-inputs kitemviews)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kjobwidgets-6.30.0
  (package
   (inherit kjobwidgets)
   (name "kjobwidgets")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1bmvi03khrp7y0gl1k6186z9bcksv4rn9lqbj0ysvipikmhy6dmz"))))
   (propagated-inputs
    (list
     kcoreaddons-6.30.0))
   (native-inputs
    (modify-inputs (package-native-inputs kjobwidgets)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kjobwidgets)
                   (prepend
                    kwidgetsaddons-6.30.0
                    knotifications-6.30.0)))))

(define-public kdbusaddons-6.30.0
  (package
   (inherit kdbusaddons)
   (name "kdbusaddons")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "15x9ypknb530zr008hfyw0pai6xncm5z0gh39gf8cvgpc02ghgh6"))))
   (native-inputs
    (modify-inputs (package-native-inputs kdbusaddons)
                   (prepend
                    extra-cmake-modules-6.30.0)))))

(define-public kauth-6.30.0
  (package
   (inherit kauth)
   (name "kauth")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "1jd8kr6xhlc96mh85nqx9rxwszpg9nwklvjqghjbpgy2mc15xdv0"))))
   (propagated-inputs
    (list
     kcoreaddons-6.30.0))
   (native-inputs
    (modify-inputs (package-native-inputs kauth)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kauth)
                   (prepend
                    kwindowsystem-6.30.0)))))

(define-public kconfigwidgets-6.30.0
  (package
   (inherit kconfigwidgets)
   (name "kconfigwidgets")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "0xqzwhnw0ppr8nyqw3qivajnk3id3pgyljlh6adrfzkag33rzzbf"))))
   (propagated-inputs
    (list
     kcodecs-6.30.0
     kconfig-6.30.0
     kwidgetsaddons-6.30.0
     kcolorscheme-6.30.0))
   (native-inputs
    (modify-inputs (package-native-inputs kconfigwidgets)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kconfigwidgets)
                   (prepend
                    kcoreaddons-6.30.0
                    kguiaddons-6.30.0
                    ki18n-6.30.0)))))

(define-public kwallet-6.30.0
  (package
   (inherit kwallet)
   (name "kwallet")
   (version "6.30.0")
   (source (origin
            (method url-fetch)
            (uri (kde-stable-frameworks name version))
            (sha256
             (base32
              "09jasdqjwx9cpclrppbpdi3bpqssww907hzq9g00f233y8frrjwk"))))
   (native-inputs
    (modify-inputs (package-native-inputs kwallet)
                   (prepend
                    extra-cmake-modules-6.30.0)))
   (inputs
    (modify-inputs (package-inputs kwallet)
                   (prepend
                    kconfig-6.30.0
                    kwindowsystem-6.30.0
                    ki18n-6.30.0
                    kcoreaddons-6.30.0
                    knotifications-6.30.0
                    kwidgetsaddons-6.30.0
                    kcolorscheme-6.30.0
                    kdbusaddons-6.30.0
                    kcrash-6.30.0)))))
