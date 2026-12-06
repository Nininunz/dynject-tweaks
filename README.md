dynject tweaks
==============

tweaks for macOS, built with the dynject workbench sdk and installed with
workbench or its `dw` tool: https://github.com/Nininunz/dynject-workbench

they lived in that repository's Examples/ folder until december 2026; their
history came along.

    SpotlightDrawer/   the number of columns in spotlight's apps grid, and a
                       lock for the window's position
    ClassicBattery/    the menu bar battery as in older macOS: the percentage
                       beside a thin-outline battery
    NotchPadding/      keeps menu bar items a set distance from the notch
    OLEDFinder/        finder's browser windows in pure black

each folder has its own README with what it does, what it hooks and which
macOS it was written against. they reach into private parts of macOS and can
stop working with any system update.


build and install
-----------------

you need xcode's command line tools, and dynject with workbench set up.

    cd SpotlightDrawer
    ./build.sh                       # build/libSpotlightDrawer.dylib
    dw tweak install . --for com.apple.Spotlight
    dw respring

each README names the app to install its tweak for. `dw tweak uninstall <id>`
removes one again.


tests
-----

    ./test-all.sh           # every build, and the test hosts of those that have one
    ./test-all.sh --quick   # builds only

the test hosts are small local apps; nothing is installed and no real app is
touched. ci runs the same script against the sdk copy in sdk/ and against
workbench's current one.


writing and publishing your own
-------------------------------

each folder here is laid out the way `dw new` lays one out, and is a fair
model for a tweak of your own: a source file, a manifest, a `build.sh`, a
readme, and for most a test host.
workbench's walkthrough goes from `dw new` to a signed repository that other
people can add:
https://github.com/Nininunz/dynject-workbench/blob/main/docs/publishing.md

what a tweak can and cannot do, and where it can load:
https://github.com/Nininunz/dynject-workbench/blob/main/docs/tweak-limits.md

these four are published in workbench's default catalog, not from this
repository.


sdk
---

sdk/ is a copy of workbench's TweakSDK so the repository builds on its own;
see sdk/README.md. `DYNJECT_SDK=<dir>` builds against another copy.


license
-------

PolyForm Noncommercial 1.0.0, see LICENSE.md. free and noncommercial: don't
sell these, or tweaks built with the sdk.
