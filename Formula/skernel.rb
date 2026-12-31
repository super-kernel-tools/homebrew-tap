# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.25/skernel-macos-aarch64"
      sha256 "8c6b69b404d20e31be7a5ba2df6b614b659ef74a20f8805d8a277d62f8d986ee"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.25/skernel-macos-x86_64"
      sha256 "aa54066b12a002db87b783108b1b7930783938f29f8fb36f9462c36e89f0d24e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.25/skernel-linux-aarch64"
      sha256 "65c978a550d18ce03da54e2bc399810ac3632ca343e9801cedb8cfae6055afcd"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.25/skernel-linux-x86_64"
      sha256 "9ef27548d9a6bf3618b55663234fffd1aeb1197d326f38ce6072b461bb45f783"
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
