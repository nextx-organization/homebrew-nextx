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
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.1/nextx-darwin-arm64.tar.gz"
      sha256 "1e55e8aad20bc5a49e5e41c8966a22beb4d77effeab0531188c5fd99df1d6ad5"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.1/nextx-darwin-x64.tar.gz"
      sha256 "66a7b1dd8da215df7333acbe09e3956056addb9a48740764c4869c45916a7641"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.1/nextx-linux-arm64.tar.gz"
      sha256 "506dbb2ddec77ef09d86a030201de2329876d030d1050f8bd27da29450520b34"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextx-cli/releases/download/v0.7.1/nextx-linux-x64.tar.gz"
      sha256 "b05e596e806d6ba224ce0802037436ca1ca75c469789fff9f6288e07af103803"
    end
  end

  def install
    bin.install "nextx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextx --version")
  end
end
