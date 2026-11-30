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
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.3.12/gymmaster-darwin-arm64.tar.gz"
      sha256 "00e2490d623f09f366de42749db35e4d579607908a2433ec88f788037d57d5a2"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.3.12/gymmaster-darwin-x64.tar.gz"
      sha256 "d4ffd636555dcfdb49f047743b7f0dcd6e7e824d8c5fc8115bcd8887506cdf88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.3.12/gymmaster-linux-arm64.tar.gz"
      sha256 "579a9c4ebcfc27e6b287cfb3bf76082c0dee22fc6d8672da769d7d854f20c8a1"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.3.12/gymmaster-linux-x64.tar.gz"
      sha256 "c461827f7f184246e507c600d43b2acabb0295195852b2935787b78c48e467d3"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
