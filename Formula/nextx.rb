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
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.3.12/nextx-darwin-arm64.tar.gz"
      sha256 "0588fd58d48f75493be5cd5b9e5c5e96566ba48e4cead31c57a746151775aa79"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.3.12/nextx-darwin-x64.tar.gz"
      sha256 "765d26a1b2087b01123afa835d1d44f81e8c44508e14044c5ac97173a1677ba5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.3.12/nextx-linux-arm64.tar.gz"
      sha256 "b44000b4b3234a85639c6fa376c6925ea59e2dc52540bcad40431516efdc7a3d"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.3.12/nextx-linux-x64.tar.gz"
      sha256 "4e12f5308c20b00aeb6060ff13b4f41e5fcf6539ab88ec22a7fe4583e2a1fdc8"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
