<p align="right">
  <strong>English</strong> | <a href="README.zh-CN.md">中文文档</a>
</p>

# SKERNEL Homebrew Tap

The [Homebrew](https://brew.sh) tap of [SKERNEL](https://github.com/super-kernel-tools/skernel), the command-line
project tool of [SuperKernel](https://github.com/super-kernel), for macOS and Linux.

```shell
brew install super-kernel-tools/tap/skernel
brew upgrade skernel
```

The formula installs the binary that SKERNEL's release publishes for the machine's platform, checked against its
SHA-256 digest. SKERNEL `1.0.0-rc.23` and later releases update the formula here when they are published. A SKERNEL
installed with Homebrew is upgraded with `brew upgrade skernel`; its `self-update` replaces nothing and says so.
SKERNEL still works under your home directory, as described in its
[README](https://github.com/super-kernel-tools/skernel#readme).

## License

[MIT](LICENSE)
