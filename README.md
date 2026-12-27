# 3p-tracy

The client part of the [Tracy](https://github.com/wolfpld/tracy) frame profiler as an [Autobuild][] package
(`tracy`, platform `common`) for Vulkanstorm. It is source code only: the viewer compiles it when it is configured
with `USE_TRACY`. The files are Tracy's own `public/` folder, unchanged, in `include/tracy/`.

The profiler and capture programs are not in the package. Take them from
[Tracy's releases](https://github.com/wolfpld/tracy/releases); any version with the same protocol number works
(0.15.0 and 0.15.1: 83).

`build-cmd.sh` fetches the tag named in `VERSION.txt` and stops unless it is the commit pinned in `TRACY_COMMIT`.
A tag `v<version>` on `main` publishes the package as a GitHub release.

## Licences

Tracy: 3-clause BSD, Copyright (c) 2017-2026 Bartosz Taudul; its licence is in the package as
`LICENSES/tracy_license.txt`. The files of this repository: MIT, see [`LICENSE`](LICENSE).

[Autobuild]: https://wiki.secondlife.com/wiki/Autobuild
