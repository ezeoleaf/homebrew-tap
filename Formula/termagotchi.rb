class Termagotchi < Formula
  desc "Terminal Tamagotchi"
  homepage "https://github.com/ezeoleaf/termagotchi"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ezeoleaf/termagotchi/releases/download/v0.3.0/termagotchi-darwin-arm64"
      sha256 "7d013aeb7f0ec8658f6ca9fc7c325aba4cceb9166703f95432d42cbec41c2853"
    end
    on_intel do
      url "https://github.com/ezeoleaf/termagotchi/releases/download/v0.3.0/termagotchi-darwin-amd64"
      sha256 "4970f7a3c3d30edcfbe917b266705e5b596a6e030339c28a36c9a52b89fe24a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ezeoleaf/termagotchi/releases/download/v0.3.0/termagotchi-linux-arm64"
      sha256 "94eaaebeb9584c7fd721f00ff3cc25effe504ea05f838caf5cd7ea2215b32aaa"
    end
    on_intel do
      url "https://github.com/ezeoleaf/termagotchi/releases/download/v0.3.0/termagotchi-linux-amd64"
      sha256 "ffc38bae68325525257752b486e3e3fdbaebd3eae49a981c78c3fdd68d6df39c"
    end
  end

  def install
    # Exactly one platform binary is downloaded.
    bin.install Dir["termagotchi-*"].first => "termagotchi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termagotchi --version")
  end
end
