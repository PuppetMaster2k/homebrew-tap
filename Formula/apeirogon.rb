# SPDX-License-Identifier: GPL-3.0-or-later
class Apeirogon < Formula
  desc "Share a keyboard, mouse and clipboard across machines"
  homepage "https://github.com/PuppetMaster2k/apeirogon"
  version "0.48.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.48.0/apeirogon-v0.48.0-aarch64-apple-darwin.tar.gz"
    sha256 "74626f6380edbccff5e4ad340d44f2f83d7775aebb15d4d4f7aa6dc4c1579c5b"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/PuppetMaster2k/apeirogon/releases/download/v0.48.0/apeirogon-v0.48.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "38cdc3e71cf8a17621edf30e1bba596a57bbd7d32d73b0639d923e14c28a6b5f"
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
