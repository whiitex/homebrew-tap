# Written by the release workflow of https://github.com/whiitex/octotask: do not edit by hand.
class Octok < Formula
  desc "Run the same git operation on every repository of a project"
  homepage "https://github.com/whiitex/octotask"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.3.1/octok-aarch64-apple-darwin.tar.gz"
      sha256 "c7a1190b77252517e5a47c774ba753c90c7d4d7d50bee14d08055201d6bb8987"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.3.1/octok-x86_64-apple-darwin.tar.gz"
      sha256 "1af35a68a716eda58ae9e322c867c9b262c47261aeebfc2f9a304393ba73069a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whiitex/octotask/releases/download/v0.3.1/octok-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2987eaff1cf0531a590ef9a93c2894c76d06054e238982acd0951a46249ee7b4"
    end
    on_intel do
      url "https://github.com/whiitex/octotask/releases/download/v0.3.1/octok-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65ca074bb7a2757ec68948ac2fffa32ab53a500c7fdf5c28ed8fd89d01f7b45f"
    end
  end

  def install
    bin.install "octok"
  end

  test do
    assert_equal "octok #{version}", shell_output("#{bin}/octok --version").strip
  end
end
