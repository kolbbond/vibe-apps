# vibe-apps

[![CI](https://github.com/kolbbond/vibe-apps/actions/workflows/ci.yml/badge.svg)](https://github.com/kolbbond/vibe-apps/actions/workflows/ci.yml)

Apps built on the [vibe](https://github.com/kolbbond/vibe) engine.

> **Status: legacy.** vibe-apps is finished and no longer actively developed.
> The latest release is the final one; it builds and its tests pass, but
> issues and pull requests may not get a response.

![vvavviz: the fluid plasma in terrain view (neon preset), driven by a track](docs/vvavviz.gif)

<sub>Music: "Hit and Run" by section31 (<a href="https://opengameart.org/content/hit-and-run">OpenGameArt</a>, CC0).
Regenerate with <code>docs/make-hero-gif.sh</code>.</sub>

- **vvavviz**: a music visualizer. Point it at a track or at live audio and it
  draws spectra, pitch and a music-driven fluid "plasma". See
  [vvavviz/README.md](vvavviz/README.md).
- **vibe-launcher**: a full-screen launcher for the vibe apps and games in a
  build's `games.json`, on the desk or on a TV (Hyprland).

## Modes

Waveform waterfall, flat plasma (lava), terrain and planet (neon):

![vvavviz: waveform waterfall, flat plasma (lava), terrain and planet (neon)](docs/vvavviz.png)

## Download

Prebuilt packages are on the [Releases](https://github.com/kolbbond/vibe-apps/releases) page:

- **Linux**: the `.AppImage` runs on its own (`chmod +x`, then run it; needs glibc 2.39+,
  e.g. Ubuntu 24.04 or newer). The `.tar.gz` needs SDL2, FFmpeg, Boost and FFTW from your distro.
- **Windows**: the installer `.exe`, or unzip the `.zip` and run `bin\vvavviz.exe`.

The packages bundle GPL libraries (FFTW, and FFmpeg's codecs on Linux), so they are
distributed under GPL-2.0-or-later; the source is MIT. See
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Build from source (Linux)

vibe-apps builds against a `vibe` checkout next to it, at the engine release this
version of the apps was built with (`v0.002.6`):

```bash
git clone --branch v0.002.6 --recurse-submodules https://github.com/kolbbond/vibe.git
git clone https://github.com/kolbbond/vibe-apps.git
make -C vibe deps          # third-party libraries (slow, once)
cd vibe-apps
make                       # = cmake --preset linux && cmake --build build
make test
build/bin/vvavviz --plasma -i
make install               # -> ~/.local (bin, share/vvavviz, lib/vibe); PREFIX=/usr/local to change
make uninstall             # removes what the last install wrote
```

The system packages vibe needs are listed in its README.

Against an installed engine instead (`cmake --install` in vibe):

```bash
cmake -S . -B build -G Ninja -DVIBE_ROOT= \
      -DCMAKE_PREFIX_PATH=<prefix> -DVIBE_DEPS_PREFIX=<vibe>/.deps/usr
cmake --build build
```

## License

The source is MIT, see [LICENSE](LICENSE). Prebuilt packages: see
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
