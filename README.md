# SimpleEQ

[![Build](https://github.com/Nicolas-Cunderlik/SimpleEqPlugin/actions/workflows/build.yml/badge.svg)](https://github.com/Nicolas-Cunderlik/SimpleEqPlugin/actions/workflows/build.yml)

A free, open-source 3-band EQ plugin (VST3 / AU / Standalone) with a real-time spectrum analyzer, built with [JUCE](https://juce.com).

<img width="100%" alt="Eq GUI in DAW" src="https://github.com/user-attachments/assets/f4cc86a8-c6cb-4cbf-a3ac-71022cd40749" />

(Image shows the VST3 open in FL Studio)

## Features

- **Low cut** and **high cut** filters with 12 / 24 / 36 / 48 dB/oct slopes
- **Peak** filter with adjustable frequency, gain and Q
- Live response curve and FFT spectrum analyzer of the processed signal

## Download & install

Get the latest version from the [**Releases page**](https://github.com/Nicolas-Cunderlik/SimpleEqPlugin/releases/latest).

### Windows (64-bit)

**Installer (recommended):** run `SimpleEQ-<version>-Windows-Setup.exe`. It installs the VST3 to
`C:\Program Files\Common Files\VST3` and, optionally, the standalone app.

**Manual:** unzip `SimpleEQ-<version>-Windows-x64.zip` and copy the `SimpleEQ.vst3` folder into
`C:\Program Files\Common Files\VST3`. `SimpleEQ.exe` is the standalone app and can be run from anywhere.

> Windows SmartScreen may warn about an unrecognised publisher because the installer is not code-signed.
> Click **More info → Run anyway**.

### macOS (Apple Silicon & Intel, macOS 11+)

Unzip `SimpleEQ-<version>-macOS-Universal.zip`, then copy:

| File                 | Destination                              |
| -------------------- | ---------------------------------------- |
| `SimpleEQ.vst3`      | `~/Library/Audio/Plug-Ins/VST3/`         |
| `SimpleEQ.component` | `~/Library/Audio/Plug-Ins/Components/`   |
| `SimpleEQ.app`       | `/Applications/` (optional, standalone)  |

The builds are not notarized by Apple, so macOS will block them at first. After copying, run this once in Terminal:

```sh
xattr -dr com.apple.quarantine ~/Library/Audio/Plug-Ins/VST3/SimpleEQ.vst3 \
  ~/Library/Audio/Plug-Ins/Components/SimpleEQ.component /Applications/SimpleEQ.app
```

### Linux (x86-64)

Extract `SimpleEQ-<version>-Linux-x64.tar.gz` and copy the `SimpleEQ.vst3` folder to `~/.vst3/`.

### After installing

Rescan plugins in your DAW. The plugin appears as **Nick's Simple EQ** by **Nicolas Cunderlik**.

> **Upgrading from 1.2 or earlier?** Delete the old `SimpleEq1.2.vst3` file from your VST3 folder
> (the Windows installer does this for you). Projects saved with the old version load in the new one automatically.

## Building from source

Requirements: CMake 3.22+, a C++17 compiler (Visual Studio 2019+, Xcode 12.4+, or GCC 7+/Clang 6+), and Git.
JUCE is downloaded automatically during configuration.

```sh
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
```

Output goes to `build/SimpleEQ_artefacts/Release/`.

Options:

- `-DFETCHCONTENT_SOURCE_DIR_JUCE=/path/to/JUCE` builds against a local JUCE checkout instead of downloading it.
- `-DSIMPLEEQ_COPY_AFTER_BUILD=ON` copies the plugin into your system plugin folder after each build
  (may require an elevated terminal on Windows).

On Linux, first install JUCE's [build dependencies](https://github.com/juce-framework/JUCE/blob/master/docs/Linux%20Dependencies.md).

### Releasing

1. Bump `VERSION` in the `project()` call in `CMakeLists.txt`.
2. Commit, then tag and push: `git tag v1.3.0 && git push origin v1.3.0`.
3. GitHub Actions builds, validates (with [pluginval](https://github.com/Tracktion/pluginval)) and packages for
   Windows, macOS and Linux, then publishes a GitHub Release with the installers attached.

## About

This project is the beginning of my DSP journey.
I plan to use it as a stepping stone for implementing an ML algorithm for polyphonic key detection and audio-to-MIDI conversion.

The low cut and high cut filters use my own implementation of a high-order Butterworth IIR filter,
found in [`Source/IIRFilter.cpp`](Source/IIRFilter.cpp).

The spectrum visualizer is implemented using a FIFO queue for processed audio samples, sending them to the message thread.
The magnitude bins are created and filled using JUCE's provided windowing and FFT/STFT functions.

## License

SimpleEQ is licensed under the [GNU Affero General Public License v3.0](LICENSE).

It is built with the [JUCE framework](https://juce.com), used under the terms of the AGPLv3.
VST is a registered trademark of Steinberg Media Technologies GmbH.
