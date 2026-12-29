class Nextx < Formula
  desc "Command-line client for NextX AI: chat, API, keys and webhooks"
  homepage "https://developers.nextx.vn/docs/cli"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.0/nextx-darwin-arm64.tar.gz"
      sha256 "447025b291be645cebb0c8c0c23811d0693ccaa2f00e06ce7e493c9776c351d4"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.0/nextx-darwin-x64.tar.gz"
      sha256 "fd56b13b9efac0aed9c6125a3118b919cee90f95ba79affe20f02962273d5eb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.0/nextx-linux-arm64.tar.gz"
      sha256 "32cb5e1bfbb581d7a9da3a5ccf7ed2447dd75f5482193e6f6e8141aa2102300f"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.0/nextx-linux-x64.tar.gz"
      sha256 "eaec8ca86f5b3fa5368ce9eb6c24105fc4f7960268d47e1caed180e925f4fc15"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
