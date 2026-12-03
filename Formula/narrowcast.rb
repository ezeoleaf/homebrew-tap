class Narrowcast < Formula
  desc "Personal News Radio — RSS feeds filtered and read aloud"
  homepage "https://github.com/ezeoleaf/narrowcast"
  url "https://github.com/ezeoleaf/narrowcast/releases/download/v0.3.0/narrowcast-darwin-amd64"
  sha256 "02a1a98b538282a6af44e99c2c07221992b4587a0aa18f5e871ab8b7cccf55f0"
  version "0.3.0"

  def install
    bin.install "narrowcast-darwin-amd64" => "narrowcast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/narrowcast -version")
  end
end
