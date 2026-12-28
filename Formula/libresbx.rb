class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.2.0"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.0/libresbx-1.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "a9df92be8e81446cea1155b7a24234293b6af48871b91e1bdaed591eabcac837"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.0/libresbx-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a224edb3abb7563e1c239777c905da76bdc24aa83850af59227986c30ba0046"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.2.0/libresbx-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe3bcb28c28079305a9fe50ec2717dd7342e0af19e13347431a168ddbd908791"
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
