# SHIFT for iPhone

The iPhone build of SHIFT (Unity 6000.6.12f1), exported from the game's source in [tgopinath/shift](https://github.com/tgopinath/shift). It's the same game as the Android app (landscape). Multiplayer runs on Photon Fusion 2.1. The Photon SDK isn't in git (Photon licence, and it holds the App ID): `ios-prepare.sh` copies it from your local copy, `~/Documents/shift/Assets/Photon` by default (set `PHOTON_DIR` to use another).

Unity's iOS player library is far over GitHub's file limit, so this repo keeps only an editor build script (`IOSBuild.cs`) and `build-ios.sh`; the script generates the Xcode project from the source.

## Build
Needs Unity 6000.6.12f1 with **iOS Build Support**, a signed-in Unity licence, and Xcode.
```
./build-ios.sh            # export and build for iPhone (unsigned)
./build-ios.sh --export   # export only; then open xcode/Unity-iPhone.xcodeproj, pick your team and run it on a device
```
The source is pinned to commit `7b18b568f54d288684bbfa54cbd1fe94e845b36b`; pass `SOURCE_REF=main` to build the latest one.

Bundle id: `com.gopinath.shift`
