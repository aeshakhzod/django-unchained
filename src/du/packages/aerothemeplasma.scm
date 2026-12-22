(define-module (du packages aerothemeplasma)
  #:use-module (guix packages)
  #:use-module (guix licenses)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix build-system cmake)
  #:use-module (guix gexp)
  #:use-module (gnu packages kde-frameworks)
  #:use-module (gnu packages kde-plasma)
  #:use-module (gnu packages qt)
  #:use-module (du packages kde))

;; Sources

(define-public aeroshell-workspace-repo
  (origin
   (method git-fetch)
   (uri (git-reference (url "https://gitgud.io/aeroshell/aeroshell-workspace.git")
                       (commit "ea5dfad53b09031b6804124fa3e938ba373bca45")))
   (sha256 (base32 "1mcfvx5gx9yr2xa9cqf6wbbl72q0cjvb641icgrl08qwkhiggpdf"))))

;;

(define-public libplasma-aero
  (package
   (inherit libplasma)
   (name "libplasma-aero")
   (version "6.8.4")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/libplasma.git")
                                (commit "66ef9ced0923403ac214a88c86b3e3591bb9e662")))
            (sha256 (base32 "0dgiw2xsy0q783m5afgvvn5yprxrfa9z1rsksispbfhc8qdc4ysw"))))
   (propagated-inputs
    (list kconfig-6.30.0         ;PlasmaConfig.cmake
          kirigami-6.30.0        ;QML module dependency
          kpackage-6.30.0        ;PlasmaConfig.cmake
          ksvg-6.30.0            ;QML module dependency
          kwindowsystem-6.30.0   ;PlasmaConfig.cmake
          qt5compat       ;QML module dependency
          qtdeclarative)) ;PlasmaConfig.cmake and PlasmaQuickConfig.cmake

   (native-inputs
    (modify-inputs
     (package-native-inputs libplasma)
     (prepend
      extra-cmake-modules-6.30.0
      (@ (gnu packages python) python))))
   (propagated-inputs
    (modify-inputs
     (package-propagated-inputs libplasma)
     (prepend
      kconfig-6.30.0         ;PlasmaConfig.cmake
      kirigami-6.30.0        ;QML module dependency
      kpackage        ;PlasmaConfig.cmake
      ksvg-6.30.0            ;QML module dependency
      kwindowsystem-6.30.0   ;PlasmaConfig.cmake
      )))

   (inputs
    (modify-inputs
     (package-inputs libplasma)
     (prepend
      kcolorscheme-6.30.0
      knotifications-6.30.0
      karchive-6.30.0
      kconfigwidgets
      kglobalaccel
      kguiaddons
      kiconthemes
      kio-6.30.0
      ki18n
      kglobalaccel)))

   (synopsis "Foundational libraries, components, and tools of the Plasma workspaces")
   (description synopsis)
   (license lgpl3)
   (home-page "https://gitgud.io/aeroshell/libplasma")))

(define-public uac-polkit-agent
  (package
   (name "uac-polkit-agent")
   (version "6.5")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/uac-polkit-agent.git")
                                (commit "9ecba7c43263eb9a9b6b88e320abd797da6c4195")))
            (sha256 (base32 "0q43rm1gbmrf4lldvjvkrnxbh1vq3vfhc05lv018bia7lm46is1w"))))
   (build-system cmake-build-system)
   (synopsis "UAC Polkit Agent is an alternative frontend designed to look like the User Account Control dialog on Windows Vista and 7")
   (description synopsis)
   (license gpl2+)
   (home-page "https://gitgud.io/aeroshell/uac-polkit-agent")))

(define-public smod
  (package
   (name "smod")
   (version "6.5")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/smod.git")
                                (commit "d6a865d2e8812f8228e5ef0a55c27bb27cfe6277")))
            (sha256 (base32 "0ds6rab41d65754l7wc24zc0ibcjs50kxhk0h7f56py8gimv03ii"))))
   (build-system cmake-build-system)
   (synopsis "This is the window decoration engine for AeroThemePlasma")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/smod")))

(define-public aeroshell-workspace
  (package
   (name "aeroshell-workspace")
   (version "6.6")
   (source aeroshell-workspace-repo)
   (build-system cmake-build-system)
   (synopsis "Contains code, components and other miscellaneous files shared between AeroThemePlasma and VistaThemePlasma, that don't belong in other projects")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/aeroshell-workspace")))

(define-public aeroshell-kwin-components
  (package
   (name "aeroshell-kwin-components")
   (version "6.5")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/aeroshell-kwin-components.git")
                                (commit "fa892d2391ab1cdca145228b5fa69b1a6f05fc10")))
            (sha256 (base32 "1d45rbnm1ajvn9qdyfi4l28pw0b2b8bd1fgmywkmxxxrg80zb07b"))))
   (build-system cmake-build-system)
   (synopsis "This repository contains AeroThemePlasma components related to KWin")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/aeroshell-kwin-components")))

(define-public aeroshell-sddm-kcm
  (package
   (name "aeroshell-sddm-kcm")
   (version "6.7.5")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/aeroshell-sddm-kcm.git")
                                (commit "8c94283c2689b3f0837efda0be8107e42a265e0f")))
            (sha256 (base32 "1yfjpvn6fmzb011sk290qmd3pn9c6ddyqfiybvmyfnndajflsgs2"))))
   (build-system cmake-build-system)
   (synopsis "This repository provides a KCM which users can use to configure an AeroShell SDDM theme's settings, including the wallpaper")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/aeroshell-sddm-kcm")))

(define-public aerothemeplasma-icons
  (package
   (name "aerothemeplasma-icons")
   (version "6.6.1")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/atp/aerothemeplasma-icons.git")
                                (commit "0100536bb0fb4b731b6cf776f3bc6dc5d3c74bfc")))
            (sha256 (base32 "0c8ziyfcvihnnaqilbfqpc4dvdsq2bvlrxwrvlrql1qqybdpkl76"))))
   (build-system cmake-build-system)
   (synopsis "Originally created by Dominic Hayes with a script. Additionally, icons from B00merang's Windows 8 theme have been used to supplement other missing icons")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/atp/aerothemeplasma-icons")))

(define-public aerothemeplasma-sounds
  (package
   (name "aerothemeplasma-sounds")
   (version "6.6.1")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/atp/aerothemeplasma-sounds.git")
                                (commit "55d2f5fd15f53cccbbb13388941b930442db1159")))
            (sha256 (base32 "0dnhk2jmlxv6klsfhmm8icwiiwlq83i8x8514h861yknr70figfg"))))
   (build-system cmake-build-system)
   (synopsis "Credit goes to QuinceTart10 and Gamer95875 for making the sound themes")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/atp/aerothemeplasma-sounds")))

(define-public aerothemeplasma
  (package
   (name "aerothemeplasma")
   (version "6.5.5")
   (source (origin
            (method git-fetch)
            (uri (git-reference (url "https://gitgud.io/aeroshell/atp/aerothemeplasma.git")
                                (commit "50af3b2fc22edbfc452472f7bb111d5584a31f05")))
            (sha256 (base32 "00w4nwjkklx8j07bcasba2b3rc932c8g2y73kpkxj6r9abr0gr02"))))
   (build-system cmake-build-system)
   (synopsis "This is a project which aims to recreate the look and feel of Windows 7 as much as possible on KDE Plasma, whilst adapting the design to fit in with modern features provided by KDE Plasma and Linux")
   (description synopsis)
   (license agpl3)
   (home-page "https://gitgud.io/aeroshell/atp/aerothemeplasma")))

;; aeroshell/plasma/components

(define-public aeroshell-components
  (package
   (name "aeroshell-components")
   ;; TODO find better way of handling these
   (version "0")
   (source aeroshell-workspace-repo)
   (build-system cmake-build-system)
   (native-inputs
    (list
     qtbase
     kitemmodels
     plasma
     extra-cmake-modules
     kconfig
     ki18n
     kio
     knotifications
     kservice
     kwindowsystem
     libksysguard
     plasma-workspace))
   (arguments
    (list
     #:phases
     #~(modify-phases %standard-phases
        (add-before 'configure 'set-env
         (lambda _
           (setenv "NINJAFLAGS" "aeroshell_components aeroshell_components_private"))))))
   (synopsis "")
   (description synopsis)
   (license agpl3)
   (home-page "")))
