class Ezmock < Formula
  desc "Author and validate fixtures for EZMock SDKs"
  homepage "https://ezmock.io/"
  version "1.0.0"

  on_arm do
    url "https://github.com/ezmock/homebrew-tap/releases/download/v1.0.0/ezmock-v1.0.0-darwin-arm64.tar.gz"
    sha256 "7e1ec036821347b39e7373eea9ffc70efe36f62176776fc43463669d6cb2cba5"
  end

  on_intel do
    url "https://github.com/ezmock/homebrew-tap/releases/download/v1.0.0/ezmock-v1.0.0-darwin-amd64.tar.gz"
    sha256 "01e6db5d76a31b56264b862f3c931c1b13ee7b5968c64657c2df6fbd5b5e33f3"
  end

  depends_on :macos

  def install
    bin.install "ezmock"
    doc.install "install.md", "third-party-notices.md", *Dir["*-LICENSE", "*-PATENTS"]
  end

  test do
    assert_match "ezmock #{version}", shell_output("#{bin}/ezmock --version")
  end
end
