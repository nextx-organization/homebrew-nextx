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
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.1/gymmaster-darwin-arm64.tar.gz"
      sha256 "0f2b18776f6b89bbd05705d7310a8dc5dbb0d09c2f0adb078c6639cc3294214d"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.1/gymmaster-darwin-x64.tar.gz"
      sha256 "f56895534a1c651de984fed9c6a628ea11a08212889c2af380a0eefbcf7ee7e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.1/gymmaster-linux-arm64.tar.gz"
      sha256 "54d8559166dcbf63f4259733bcaba8a816ad1c608746cd1047a515166ad58513"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.7.1/gymmaster-linux-x64.tar.gz"
      sha256 "e8b89fa96048ffeb93bc0fabf2901525a4a3a51e02fc0974df0fd6ce9e040031"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
