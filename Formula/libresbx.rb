class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.1.1"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.1/libresbx-1.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "222da48016585f70d07d4fb0d91f9f50d2875aa60426fdc9dd9a519d23a07404"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.1/libresbx-1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9f22e327eb138625e02771622268f1566864a0a6ace89ac656a7a304c2a271a"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.1/libresbx-1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a78d2271bf10c86bcd3d29ed22b965d570a6abb5fd88f69960b26b33c8fec36"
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
