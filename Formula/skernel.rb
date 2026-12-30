# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.24/skernel-macos-aarch64"
      sha256 "577941df82de95e72c5ba39df8e772e7e8a058c320fa5fd05831d635a4aefc8f"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.24/skernel-macos-x86_64"
      sha256 "7876336d7cb66f1af40e3767f37529b310af6ecc750f1c3223e8ef7945453b37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.24/skernel-linux-aarch64"
      sha256 "70822d6802349e3fc94f72c0a5d99c678609281ed18c764aa8a9ebaa9fa87f47"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.24/skernel-linux-x86_64"
      sha256 "ea247f9d827fcb0f4ac7d8cf1830db8ddea6b521c8c5d8688e0465cd7a0f6a85"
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
