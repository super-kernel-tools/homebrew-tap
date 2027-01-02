# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.30/skernel-macos-aarch64"
      sha256 "7ba4a26dd9ace2f26585ef93e401385bf3af6ff05b6c646056ac24c21cc5ae62"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.30/skernel-macos-x86_64"
      sha256 "c8d503419e9654f0154208fb25dba5536852f2df519d4780db11cca8fb727bf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.30/skernel-linux-aarch64"
      sha256 "01c142c391bdd7ee4d040831fbd37ed1cf0dcf8288fc1cf30bb593a725ae517b"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.30/skernel-linux-x86_64"
      sha256 "64a08eb5906d5ffd7caffd4c0017952b09c698b67e0e268a9cf396cd72f4e9a5"
    end
  end

  # The binary keeps a directory of its own, with the mark that tells self-update to leave upgrades to Homebrew. The
  # completion scripts are the ones that it prints. zsh loads _skernel as the body of a function of that name at the
  # first Tab, when the script only registers its own function, so the line appended to it completes that Tab too.
  def install
    libexec.install File.basename(stable.url) => "skernel"
    (libexec/"skernel").chmod 0755
    (libexec/"INSTALLER").write "homebrew\n"
    bin.install_symlink libexec/"skernel"
    generate_completions_from_executable(libexec/"skernel", "completion")
    (zsh_completion/"_skernel").append_lines 'if [ "$funcstack[1]" = "_skernel" ]; then _sf_skernel "$@"; fi'
  end

  test do
    assert_equal "SKERNEL #{version}", shell_output("#{bin}/skernel --version").strip
  end
end
