dynject tweak sdk (copy)
========================

a copy of `TweakSDK/` from dynject-workbench, taken at its commit 248cf7b.
the tweaks here compile against it so the repository builds on its own.

don't edit it here. to update, copy `TweakSDK/include/*.h` and `TweakSDK/*.m`
over these files and note the new commit above. ci also builds every tweak
against workbench's current sdk, so a breaking change there shows up before
the copy is refreshed.

    DYNJECT_SDK=/path/to/dynject-workbench/TweakSDK ./test-all.sh
