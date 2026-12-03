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
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.4.0/nextx-darwin-arm64.tar.gz"
      sha256 "5ef540f8f3a9064f3875fb7727afaa6debd090de9390053ac89409bd2cd37155"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.4.0/nextx-darwin-x64.tar.gz"
      sha256 "ba382aa6c985adac574535a64716c048105a1c561eda2fc429711a1477b39c6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.4.0/nextx-linux-arm64.tar.gz"
      sha256 "348894098196f59329307baf86c3263980e47fd4ff0364e63c5afd83b05d0118"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.4.0/nextx-linux-x64.tar.gz"
      sha256 "910e55ee40dca3105aa6f25e74028fb0702fbf95c924c4a15973c9ed801a2afa"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
