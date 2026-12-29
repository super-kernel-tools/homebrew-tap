# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Toolkit for the SuperKernel framework"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.23/skernel-macos-aarch64"
      sha256 "4aceb8495effd18798f19693c8aef1048bc981366d2d8c5534ed140e7ff565c2"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.23/skernel-macos-x86_64"
      sha256 "1d9f5eee7bd41b950c4a2218acad0d324573aac7a530d7eb9352d5bbd1945b3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.23/skernel-linux-aarch64"
      sha256 "a38d3eadc39f2cb38fb9026004e3975bc127bd0401b04b8a19c7422e2fb6edce"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.23/skernel-linux-x86_64"
      sha256 "7ec2ce62be12173899bb15e9dfb33e700ec4ff97f1d8adb72eb1793e903164d0"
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
