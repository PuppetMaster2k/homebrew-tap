# SPDX-License-Identifier: GPL-3.0-or-later
class Apeirogon < Formula
  desc "Share a keyboard, mouse and clipboard across machines"
  homepage "https://github.com/PuppetMaster2k/apeirogon"
  version "0.47.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.47.0/apeirogon-v0.47.0-aarch64-apple-darwin.tar.gz"
    sha256 "538b1036fabc9d26a2c52304e812da422f386131258238f8f67757c86a1753fb"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.47.0/apeirogon-v0.47.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a3479b1bf8bc7824689def907ee7272eaae959f1a8f8469b0c6473d0e6ab15ab"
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
