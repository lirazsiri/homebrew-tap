class Libresbx < Formula
  desc "Run coding agents and commands in isolated microVMs"
  homepage "https://github.com/lirazsiri/libresbx"
  version "1.1.2"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.2/libresbx-1.1.2-aarch64-apple-darwin.tar.gz"
    sha256 "5998a861978383da74a189a2a09badd817aaaf56e3eaca79ebb83a1499d1d514"
  end

  on_linux do
    on_arm do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.2/libresbx-1.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "278d03b873b1bac3c322dad14a397e24ba08b9056caadafc312d2d963e3b27f3"
    end
    on_intel do
      url "https://github.com/lirazsiri/libresbx/releases/download/v1.1.2/libresbx-1.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57c4a1ce3783a80719808357fb598d6dfa8e018d79fd7d69a6a4ae6cf521753e"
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
