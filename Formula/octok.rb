# Written by the release workflow of https://github.com/whiitex/octotask: do not edit by hand.
class Octok < Formula
  desc "Run the same git operation on every repository of a project"
  homepage "https://github.com/whiitex/octotask"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.1.0/octok-aarch64-apple-darwin.tar.gz"
      sha256 "d6a9d5b855f15a8deef908567c58568a41d59dfcdc084bcc7cd4a59e4be9e445"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.1.0/octok-x86_64-apple-darwin.tar.gz"
      sha256 "ee75448bf9fc489fb76a10f6fb3df20e9dc81d303b596462be360821c5889389"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.1.0/octok-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f61136e9b5cb8ac2b4ee4d56aecf9103cbe55373e11f0d859d7ed54323bee0a1"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.1.0/octok-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70975691be221a8433f5764235e66e643481d0df5bc376599c84ba73d4a44fff"
    end
  end

  def install
    bin.install "octok"
  end

  test do
    assert_equal "octok #{version}", shell_output("#{bin}/octok --version").strip
  end
end
