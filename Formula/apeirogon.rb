# SPDX-License-Identifier: GPL-3.0-or-later
class Apeirogon < Formula
  desc "Share a keyboard, mouse and clipboard across machines"
  homepage "https://github.com/PuppetMaster2k/apeirogon"
  version "0.46.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.46.0/apeirogon-v0.46.0-aarch64-apple-darwin.tar.gz"
    sha256 "8c06feda8c7377a7cdc80c34c067ca71859dd3308710a3a27df9cc7369a3bfb8"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.46.0/apeirogon-v0.46.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5fd2724184244f6b601dc32de5237d210b5c24d6117822159f1ec6a04183c8eb"
  end

  def install
    bin.install "apeirogond", "a7n", "a7n-gui"
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      Releases are unsigned. Grant Accessibility and Input Monitoring
      permissions again after every update.
    EOS
  end

  test do
    system "#{bin}/a7n", "--version"
  end
end
