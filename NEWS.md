# `v1.8.3` (2026-11-30)

* The `m1-san` platform now runs on the `xcode-27` runner (macOS 27)
  and uses Xcode 27.2 with the macOS 27.2 SDK, to match CRAN's M1-SAN
  machine. It also sets  `MallocNanoZone=0` and
  `UBSAN_OPTIONS=print_stacktrace=1`, so UBSan reports include a stack
  trace (#47).

# `v1.8.2` (2026-11-30)

* The BSD actions now default to the latest releases that vmactions
  supports: FreeBSD 15.1, NetBSD 11.0, OpenBSD 7.9 and DragonFlyBSD 6.4.2.
  The example workflows list the currently supported releases.

* [setup-r-freebsd] FreeBSD 13.x is end of life and not supported any
  more. It is removed from the example and test workflows.

* Updated the GitHub Actions macOS image versions to macOS 26.

* [setup-deps] The package cache key now includes the platform name to
  avoid cache collisions between incompatible (e.g. sanitizer) builds.

# `v1.8.1` (2026-09-29)

* All actions now pin the third-party actions they use to full commit
  SHAs, so they work in repositories that require pinned actions.

# `v1.8.0` (2026-09-29)

* [checkout] New `autocrlf` input parameter, to set git's `core.autocrlf`
  option for the checkout (#19).

* New container: clang23.

* [setup-r-sysreqs] installs XQuartz 2.8.7 beta3 now (#38).

* [setup-r-*bsd] Pin the `vmactions/*-vm` actions to full commit SHAs,
  so they work in repositories that require pinned actions.

# `v1.7.7` (2026-07-22)

* [setup-r-netbsd] Use NetBSD 10.1, since R is broken in NetBSD 10.0.

# `v1.7.6` (2026-07-22)

* [setup-r-*bsd] Install pak from CRAN if no pak binary is available
  from github.com/r-lib. Also, these actions now fail if pak is not
  available, i.e. if both the GitHub and CRAN installations fail.

# `v1.7.5` (2026-06-28)

* The `macos` platform now uses the `macos-15-intel` runner,
  as `macos-13` has closed down.

# `v1.7.4` (2026-06-09)

* New `vnu` container.

* Update action versions, to use node 24, node 20 is deprecated at GHA.

# `v1.7.3` (2026-03-16)

* [setup-r-openbsd] Add OpenBSD 7.7 and 7.8, default is 7.8 now.

* [register-redhat] uses node 24 now, node 20 is deprecated at GHA.

* New containers: clang21, clang22, gcc16.

# `v1.7.2` (2026-02-11)

* [setup-r-freebsd] Fix R installation on FreeBSD 13.4 & 14.2.

* [setup-r-sysreqs] Use the Sonoma build of the CRAN system
  libraries, on arm64 macOS.

# `v1.7.1` (2026-01-07)

* [setup-r-openbsd, setup-r-freebsd, setup-r-netbsd, setup-r-dragonflybsd]
  Fix `Rscript` shell after vmactions infrastructure changes.

# `v1.7.0` (2025-10-06)

* [register-redhat]: the is a new action to register a RetHat
  system with `subscription-manager`, and unregister it at the
  end of the workflow (@jeroen, #35).

* New container: `lto`.

* [run-check]: use `tools/valgrind.supp` and `inst/valgrind.supp`
  as additional Valgrind suppressions in the `valgrind` container.

* [run-check]: `pre-checks` scripts work correctly now for
  containers, this fixes checks on the `valgrind` container.

* [setup-r-openbsd]: now works with older OpenBSD versions, they
  need a different OpenBSD mirror.

* [debug-shell]: has improvements on Window, it uses the latest
  tmate and also installs MSYS2.

# `v1.6.6` (2025-04-21)

* [run-check]: Use macos-15 to more closely resemble CRAN's machine
  (@jonkeane, #34).

# `v1.6.5` (2025-03-11)

* [setup-r-sysreqs]: new `arch` input parameter, to be able
  to install `x86_64` packages on `arm64` runners.

# `v1.6.4` (2025-03-10)

* [setup-r-sysreqs]: update system packages from CRAN and
  R-universe.

# `v1.6.3` (2025-02-26)

* New container: `gcc-asan`.

# `v1.6.2` (2025-02-26)

* New container: `gcc15`.

# `v1.6.1` (2025-02-05)

* `clang-ubsan` now correctly fails on undefined sanitizer errors.

# `v1.6.0` (2025-02-04)

* New platform: `m1-san`, arm64 macOS with a recent Xcode and
  sanitizers.

* New platform: `clang-ubsan`, clang 19 with undefined behavior
  sanitizer.

* [setup-r-netbsd]: now works if `PATH` does not include `/usr/sbin/`.

* [setup-r-freebsd]: now installs pak from source if there is no
  binary pak build available.

# `v1.5.0` (2024-12-05)

* New (experimental) `ssh-server` action.

# `v1.4.3` (2024-11-06)

* The `setup-r-*bsd` actions set `NOT_CRAN=true`, unless it is already set,
  similarly to the `r-lib/actions/setup-r` action.

* The `setup-r-netbsd` action now installs the X11 libraries.

* The workflows for the `setup-r-*bsd` actions are simpler now.

# `v1.4.2` (2024-11-06)

* The `setup-r-freebsd` action now uses the `/bin/sh` shell on older
  FreeBSD releases as well.

* The default release of the `setup-r-openbsd` action is now '7.6', which
  is the latest release, instead of '14.1' which does not make sense and
  was a copy-paste error.

* The `platform-info` action now always uses the
  `r-hub/actions/debug-shell@v1` action, so all workflows that use it
  create an interactive shell now on debug re-runs.

# `v1.4.1` (2024-11-05)

* New platforms: `clang20` and `noremap`.

# `v1.4.0` (2024-10-30)

* New actions: `setup-r-netbsd`, `setup-r-dragonflybsd`.

* Improved `setup-r-freebsd` and `setup-r-openbsd` actions:
  - Fix package caching.
  - Install qpdf.
  - Do not use sshfs, it causes issues.
  - Copy `$GITHUB_WORKFLOW` files to VM before `Rscript`,
    copy then back after.

* Do not set `NOT_CRAN=true` on VMs.

# `v1.3.0` (3024-10-24)

* New actions: `setup-r-freebsd`, `setup-r-openbsd` and `debug-shell`.

# `v1.2.3` (2024-10-15)

* Fixed `setup` action so it works without R being installed on the VM.
  It is not pre-installed on the new `ubuntu-latest` any more.

# `v1.2.2` (2024-10-11)

* Automatic quarto installation is now disabled because it does
  not work on many containers (#25, @pawelru).

# `v1.2.1` (2024-05-27)

* Fail job for UBSAN errors (#16).

# `v1.2.0` (2024-05-27)

* New `rchk` and `clang19` containers.

# `v1.1.11` (2024-05-25)

* New `c23` container.

# `v1.1.10` (2024-05-24)

* New `gcc14` container.

# `v1.1.9` (2024-05-13)

* `r-hub/checkout@v1` now does not forward `token`, it breaks the build
  if it is missing.

# `v1.1.8` (2024-05-12)

* `r-hub/checkout@v1` forwards the `token` and `submodules` parameters to
  `actions/checkout` (#15).

# `v1.1.7` (2024-05-09)

* `r-hub/setup-deps@v1` now uses a better cache key, so builds don't use
  packages from incompatible R builds
  (https://github.com/r-hub/rhub/issues/602).

# `v1.1.6` (2024-05-09)

* `r-hub/setup-deps@v1` always installs Pandoc now.

# `v1.1.5` (2024-05-09)

* `r-hub/setup-r-sysreqs@v1` now installs XQuartz on macOS by default.

# `v1.1.4` (2024-05-07)

* `r-hub/setup-r-sysreqs@v1` uses updated URLs to download the system
  package bundles.

# `v1.1.3` (2024-04-28)

* Fix macOS platforms, `macos-latest` is now arm64, so we need to
  use `macos-13` to run x86_64 jobs.

# `v1.1.2` (2024-04-19)

* Do not use dev `r-lib/actions` any more.

# `v1.1.1` (2024-03-29)

* `r-hub/setup-r@v1` now uses `r-hub/setup-r-sysreqs` to install system
  packages on macOS.

# `v1.1.0` (2024-03-29)

* New `r-hub/setup-r-sysreqs@v1` action.

# `v1.0.1` (2024-03-28)

* First version.
