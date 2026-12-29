<p align="right">
  <a href="README.md">English</a> | <strong>中文文档</strong>
</p>

# SKERNEL Homebrew Tap

[SuperKernel](https://github.com/super-kernel) 的命令行项目工具 [SKERNEL](https://github.com/super-kernel-tools/skernel)
的 [Homebrew](https://brew.sh) tap，适用于 macOS 和 Linux。

```shell
brew install super-kernel-tools/tap/skernel
brew upgrade skernel
```

formula 安装 SKERNEL 发布中对应本机平台的二进制，并按其 SHA-256 摘要校验。SKERNEL `1.0.0-rc.23` 及之后的版本在发布时会更新这里的
formula。用 Homebrew 安装的 SKERNEL 通过 `brew upgrade skernel` 升级；它的 `self-update` 不替换任何文件，并会说明原因。SKERNEL
仍在你的主目录下工作，详见它的 [README](https://github.com/super-kernel-tools/skernel/blob/main/README.zh-CN.md)。

## 许可证

[MIT](LICENSE)
