# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.27/skernel-macos-aarch64"
      sha256 "a59b36ff05d5675e8b596a0e8188f2bb6575cc5c77e7e934c508dcb3f86a3c54"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.27/skernel-macos-x86_64"
      sha256 "41bd67daf04cce7e5b608c4721f9254105433c0d07b26aaf5d601aab16c3a9de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.27/skernel-linux-aarch64"
      sha256 "5cbd1ce0ef6fb936636d7a8744801afeea435ba05927e5f9b840ae4c87e2072f"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.27/skernel-linux-x86_64"
      sha256 "2fcee764f88b43eec7f8d87483199c951a7ad6601eb1f2216ad25f57a04d3509"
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
