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
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.5.0/gymmaster-darwin-arm64.tar.gz"
      sha256 "e80eaa1423d0132f20096126e85949286b3bdd73828758034179b40d3fc11c5b"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.5.0/gymmaster-darwin-x64.tar.gz"
      sha256 "fd9f5897602e5b53a51d1b0b9f69dd2a67f0f338738992146635aa189bcaa2de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.5.0/gymmaster-linux-arm64.tar.gz"
      sha256 "496ecf15c50a334c43b1b1b3cb5534269b534e9be73788179667c259bd61aac9"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.5.0/gymmaster-linux-x64.tar.gz"
      sha256 "6c450767a0cba3282811e24a09e1647df51f7acd81bb6196c7574688ca87fca5"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
