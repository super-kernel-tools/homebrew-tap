# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.26/skernel-macos-aarch64"
      sha256 "593d728fecb043df4ae577bdd60386f53fb6e7936ebed51908033710e9d3aaf9"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.26/skernel-macos-x86_64"
      sha256 "0013a3bc73c2bc89fce2b94b71f924d57141005377b29cbe79125e644e62fbe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.26/skernel-linux-aarch64"
      sha256 "f523976ce8d6d6ab1165e67b0b0f11e68a5029cbd7f3c31424804505adc1e775"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.26/skernel-linux-x86_64"
      sha256 "f2afa4ed24313e9eff3d3442df40cf5677369f9e6e90c7a6535611ee9c898e75"
    end
  end

  # The binary keeps a directory of its own, with the mark that tells self-update to leave upgrades to Homebrew.
  def install
    libexec.install File.basename(stable.url) => "skernel"
    (libexec/"skernel").chmod 0755
    (libexec/"INSTALLER").write "homebrew\n"
    bin.install_symlink libexec/"skernel"
  end

  test do
    assert_equal "SKERNEL #{version}", shell_output("#{bin}/skernel --version").strip
  end
end
