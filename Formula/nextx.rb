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
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.5.0/nextx-darwin-arm64.tar.gz"
      sha256 "89bce7cefed76a6ecde922686af4345c0e36d27d076fb44ce0f0f9c3b62f1e77"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.5.0/nextx-darwin-x64.tar.gz"
      sha256 "b7626146589426e7dd92d5e8f2086502ac5f116751119eb7e4d3d0dc91ec00ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.5.0/nextx-linux-arm64.tar.gz"
      sha256 "eabe3bee95a1e46a26a560d1e331584f2287b4a4bb5cbdf15a91d692f16de623"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.5.0/nextx-linux-x64.tar.gz"
      sha256 "aec41a67f25d3a4a58580367a9d3edccb2c9d50c32e7d866580b240b4d6e689e"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
