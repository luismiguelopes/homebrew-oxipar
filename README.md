# homebrew-oxipar

Homebrew tap for [oxipar](https://github.com/luismiguelopes/oxipar), a fast PAR2 tool written in Rust.

```sh
brew tap luismiguelopes/oxipar
brew trust --formula luismiguelopes/oxipar/oxipar
brew install oxipar
```

Homebrew loads formulae from taps outside its own only once you trust them; the
second line trusts this one formula (`brew trust luismiguelopes/oxipar` trusts the
whole tap).

The formula installs the prebuilt binaries from the oxipar releases: a universal binary on macOS (Apple Silicon and Intel) and a static musl binary on Linux (x86-64 and aarch64).

The formula is available under the MIT license, like oxipar itself (which is also available under Apache-2.0).
