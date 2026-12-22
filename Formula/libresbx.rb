class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.1.0"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.0/libresbx-1.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "a60f5c9303c67afd1e03c43098b39f5a2c2219cbf599c7801bf4270efa2fc75e"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.0/libresbx-1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42099230eb2cb1394be9c51cc7768cc96f99314af71311e0641ab27099dbac2c"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.0/libresbx-1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a08daec8d5f527a910a6cbb538975e63adb48bcece2dfbac77b613b7225a99a"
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
