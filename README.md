# FFmpeg multimedia tools packaging

This recipe rebuilds the Debian Trixie amd64 source package `ffmpeg` at `7:7.1.6-0+deb13u1` without downstream patches.

[Package CI](.github/workflows/package-ci.yml) runs on pushes to `main` and builds the targets pinned at the pushed branch tip. These checks use a temporary signed APT repository.

Package CI builds the recipe, verifies a signed APT install, and compares advisory scan results for the distro package and rebuild. The installed smoke test uses FFmpeg to encode a generated tone as FLAC, checks the stream with `ffprobe`, and compares the decoded PCM bytes with the original.

The [Debian main snapshot](https://snapshot-fastly.debian.org/archive/debian/20261211T144208Z/) pins main and updates dependencies. The [Debian security snapshot](https://snapshot-fastly.debian.org/archive/debian-security/20261211T175413Z/) pins the source, vendor binaries, and security dependencies. CI retains verified source and toolchain reports. These builds are for CI testing only.
