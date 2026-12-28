class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.2.1"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.1/libresbx-1.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "2d2ce71aca39da1c5a1dd7d986f28b3d63a3a82485e43892ebe0230ad148163f"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.1/libresbx-1.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f045f69968db42e080742c1def9076b694b6b7ff63a082c3716c6e74980e9f1"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.1/libresbx-1.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b13aa29d0bfb2dc5280191a43277901325b4910d007cdb48dc3797454719fda3"
    end
  end

  depends_on "git"

  def install
    libexec.install "bin", "python", "licenses"
    bin.install_symlink libexec/"bin/sbx", libexec/"bin/libresbx"
    man1.install "share/man/man1/sbx.1"
    man1.install_symlink "sbx.1" => "libresbx.1"
  end

  test do
    assert_match "Usage: sbx", shell_output("#{bin}/libresbx --help")
    assert_match "python/bin/msb", shell_output("#{bin}/sbx --dry-run /bin/echo hello")
    assert_equal [], JSON.parse(shell_output("#{bin}/sbx ls --json"))
  end
end
