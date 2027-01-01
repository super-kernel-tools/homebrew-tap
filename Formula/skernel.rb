# Rendered by the release of super-kernel-tools/skernel from its .github/homebrew/skernel.rb, which every new release
# replaces this file with; change that template instead.
class Skernel < Formula
  desc "Command-line project tool for SuperKernel applications"
  homepage "https://github.com/super-kernel-tools/skernel"
  version "1.0.0-rc.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.29/skernel-macos-aarch64"
      sha256 "1d73e36280ede6b20db72ac16b0312ddc7c4922615feb9b7cb60210bf0ba0d60"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.29/skernel-macos-x86_64"
      sha256 "4c22f4a3f51697b7af493a4e61459f85a3feb63ac9381aeb13e67d173c8c4a48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.29/skernel-linux-aarch64"
      sha256 "c58427319ee1298346267b681cb0b10c2526c3e422b6ed7f1c44b51cda4d1167"
    end
    on_intel do
      url "https://github.com/super-kernel-tools/skernel/releases/download/1.0.0-rc.29/skernel-linux-x86_64"
      sha256 "1f6881646a912c668621e3d5babaef4ce11f12b2dbcb801f2ebf9eb19a9c2da3"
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
