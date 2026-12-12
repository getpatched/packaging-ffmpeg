# FFmpeg multimedia tools packaging

This recipe builds `7:7.1.6-0+deb13u1+getpatched1` from the exact Debian 13 Trixie amd64 source `7:7.1.6-0+deb13u1` without GetPatched patches. [Upstream FFmpeg](https://ffmpeg.org/) · [Package manifest](package-manifest.json) · [Pinned target](targets/debian/trixie-amd64.json) · [Patch metadata](patches/metadata.json)

[Package CI](.github/workflows/package-ci.yml) runs on pushes to `main` and builds the targets pinned at the pushed branch tip. These checks use a temporary signed APT repository.

Package CI builds the recipe, verifies a signed APT install, and compares advisory scan results for the distro package and rebuild. The installed smoke test uses FFmpeg to encode a generated tone as FLAC, checks the stream with `ffprobe`, and compares the decoded PCM bytes with the original.

The [Debian main snapshot](https://snapshot-fastly.debian.org/archive/debian/20261211T144208Z/) pins main and updates dependencies. The [Debian security snapshot](https://snapshot-fastly.debian.org/archive/debian-security/20261211T175413Z/) pins the source, vendor binaries, and security dependencies. CI retains verified source and toolchain reports. These builds are for CI testing only.

Package CI tests Debian Trixie amd64 userspace in Linux containers that share the runner kernel. This recipe has no kernel-specific test matrix. [GetPatched support scope](https://github.com/getpatched/platform/blob/main/docs/project-policies.md#support-scope)
