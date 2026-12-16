# SPDX-License-Identifier: GPL-3.0-or-later
class Apeirogon < Formula
  desc "Share a keyboard, mouse and clipboard across machines"
  homepage "https://github.com/PuppetMaster2k/apeirogon"
  version "0.45.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.45.0/apeirogon-v0.45.0-aarch64-apple-darwin.tar.gz"
    sha256 "5b6c2f9e21f27866eecdfa58f4d9f236aed0976ad1077b263bc699346d78f393"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.45.0/apeirogon-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e78ef1052c83ecae445f74ef1077ba434b8cd3dada30c6e2200249a44e5ff355"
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
