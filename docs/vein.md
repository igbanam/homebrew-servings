# vein
Rails-like web framework written in Blood

## Installation

```bash
brew tap igbanam/servings
brew install igbanam/servings/vein
```

For macOS on Apple silicon, and Linux on arm64 or x86-64 with glibc 2.36 or newer (Debian 12,
Ubuntu 24.04).

`vein` runs [Blood](https://blood-lang.org) to check, test and build apps, and needs Blood 0.0.30
exactly. Blood also needs Clang 18 or newer on arm64 (Apple Clang 17 on a Mac), Clang 16 or newer
on x86-64, Git and, on Linux, lld.

Then make an app with `vein new blog`. The [documentation](https://igbanam.github.io/vein/docs/)
has the rest.
