# LibreSBX for Homebrew

This is the publisher-maintained tap for [LibreSBX](https://github.com/lirazsiri/libresbx).
It installs the CLI with its private Python and Microsandbox runtime.

```sh
brew install lirazsiri/tap/libresbx
sbx doctor
```

Requires Apple silicon macOS 14+ with virtualization or x86-64/ARM64 Linux
with glibc 2.28+ and read/write access to /dev/kvm. Git projects require Git.
Run `brew upgrade lirazsiri/tap/libresbx` to update. Use
`brew uninstall lirazsiri/tap/libresbx` to remove the package.
Uninstalling does not delete your sandboxes.
