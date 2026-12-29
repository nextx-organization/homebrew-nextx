class Gymmaster < Formula
  desc "Command-line client for Gym Master AI: chat, API, keys and webhooks"
  homepage "https://developers.gymmaster.vn/docs/cli"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.0/gymmaster-darwin-arm64.tar.gz"
      sha256 "6733fa4516e830f1af8bbbaa22c981e997d5fa0ae03d7a8bb89014ec9becb5c8"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.0/gymmaster-darwin-x64.tar.gz"
      sha256 "38a63351f00d50f003b583c881a121289ab676e8ae69048153ee14156802a4af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.0/gymmaster-linux-arm64.tar.gz"
      sha256 "00c73f4283b351428bc30a26625e539ca326345d6444820a597d902235a627dd"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.0/gymmaster-linux-x64.tar.gz"
      sha256 "736a8b5a04cdf3f0f3e613f167fa66a00a88c5c522b1d2e1c73e2562400c66d6"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
