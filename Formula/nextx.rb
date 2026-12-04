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
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.6.0/nextx-darwin-arm64.tar.gz"
      sha256 "f174b641c5580ca0f5eb0be6c4087315e9208c38cd283ed682a81fb3625d7cab"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.6.0/nextx-darwin-x64.tar.gz"
      sha256 "201c4eb17ab5db0133c1541aee352470bad9f57c28fb5888d9b45c75c25131cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.6.0/nextx-linux-arm64.tar.gz"
      sha256 "1bfc4248f9de966554aa5ed04e698714e7ef30b80c337e507904753f2e17c81e"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.6.0/nextx-linux-x64.tar.gz"
      sha256 "7b134f776b13e099120468c975670b4b6ceb866027f62d80a4e86303ffdbb812"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
