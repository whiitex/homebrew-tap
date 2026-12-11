# Written by the release workflow of https://github.com/whiitex/octotask: do not edit by hand.
class Octok < Formula
  desc "Run the same git operation on every repository of a project"
  homepage "https://github.com/whiitex/octotask"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.2.0/octok-aarch64-apple-darwin.tar.gz"
      sha256 "871bf836b9debcb99a6b8295cb61dcfb7a84f33fce162a872261c2d0d3db5b93"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.2.0/octok-x86_64-apple-darwin.tar.gz"
      sha256 "1654cf428a413a654ddc0808c266f9bdcd6470499305520427b96397865d3ec8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.2.0/octok-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbc416cb2828d3def1f8d96b4a34f6a05f56a1fd0e8e83f21b84cd05020bb8d7"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.2.0/octok-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6297923e4859ce483edba3b7af58cffa75f03983028007f277a616dd7fca272a"
    end
  end

  def install
    bin.install "octok"
  end

  test do
    assert_equal "octok #{version}", shell_output("#{bin}/octok --version").strip
  end
end
