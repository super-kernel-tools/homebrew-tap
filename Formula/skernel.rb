# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.28/skernel-macos-aarch64"
      sha256 "cabbc433330fab1e7c86694b11a06b3e7ee66efecf3eddb660915afdcc4d250a"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.28/skernel-macos-x86_64"
      sha256 "33bc272e6d559962be39c5b31d61064877d10389864ec7d5f1057b9e8542b500"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.28/skernel-linux-aarch64"
      sha256 "1836f6a0e272ff06e47d654681bddc14a50079df2b12c43dd750ea2fa8d2a225"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.28/skernel-linux-x86_64"
      sha256 "b785aeed82f4e688539647616ca4e75ee411e074b309599e173d4d356dd8943d"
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
