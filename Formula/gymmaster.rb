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
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.4.1/gymmaster-darwin-arm64.tar.gz"
      sha256 "14a2852bda56a249eb969754360b5510422fa2895781834f3eae6a9cdd59d274"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.4.1/gymmaster-darwin-x64.tar.gz"
      sha256 "4c86a594781ecc711e35ed0dc58a9b740dd34d4f1e58af7f8b811207750c30f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.4.1/gymmaster-linux-arm64.tar.gz"
      sha256 "b74911b21d9c903de43ca1f8c697dab48df36e0e4e5f25a36e2d97851c28b3e6"
    end
    on_intel do
      url "https://github.com/nextx-organization/gymmaster-cli/releases/download/v0.4.1/gymmaster-linux-x64.tar.gz"
      sha256 "609faf96a8adf4e44a5bc8a62369e3493a999a3cc8696c59419f69db0ce7c9c3"
    end
  end

  def install
    bin.install "gymmaster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gymmaster --version")
  end
end
