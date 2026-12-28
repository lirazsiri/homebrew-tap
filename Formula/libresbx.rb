class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.2.2"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.2/libresbx-1.2.2-aarch64-apple-darwin.tar.gz"
    sha256 "2f55a26e015c51be4dee8989d04268e1aa29bcaebd5ae6a8c5a8377106e0b9d4"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.2/libresbx-1.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d1e89a28e49e1879cb9b591280bdd9dae95d48268fe4d848df9a85502f4c73c"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.2/libresbx-1.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de15678f3c8b2ffef9e7c3b957ce0a0efcfccc8b542e8e4417f7e18f2f6b923b"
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
