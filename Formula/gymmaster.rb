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
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.6.0/gymmaster-darwin-arm64.tar.gz"
      sha256 "56d527d36e344e4bbd5d98966e0001a9edee235b81f36145b8d7988493bc4134"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.6.0/gymmaster-darwin-x64.tar.gz"
      sha256 "d4c2d938760a14fb95e209ef17bd3ce66a578d2d79cba9c44d5d169544274b3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.6.0/gymmaster-linux-arm64.tar.gz"
      sha256 "c661e191c5dcedeb4cc7402f6058738dc7488c03551c7a5242c71ba0febb60a8"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.6.0/gymmaster-linux-x64.tar.gz"
      sha256 "bdce48ed0ff68044328ef5f5f3fb2cb56c83e16eb2a393b4e3e886848695005d"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
