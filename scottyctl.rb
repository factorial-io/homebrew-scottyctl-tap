class Scottyctl < Formula
  desc "CLI tool for Scotty"
  homepage "https://github.com/factorial-io/scotty"
  version "v0.9.0"

  head do
    url "https://github.com/factorial-io/scotty.git", branch: "next"
    depends_on "rust" => :build
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/factorial-io/scotty/releases/download/v0.9.0/scottyctl-aarch64-apple-darwin.tar.gz"
      sha256 "1cb9c1cb87b08adb4a2964dbff3d4ecb3be010009601a18b25da42d6230c1398"
    elsif Hardware::CPU.intel?
      url "https://github.com/factorial-io/scotty/releases/download/v0.9.0/scottyctl-x86_64-apple-darwin.tar.gz"
      sha256 "8843ee4449a3ecee7e663ed37e14d91c878f074fee78e3f4db2b9079de4d8119"
    end
  end

  on_linux do
    url "https://github.com/factorial-io/scotty/releases/download/v0.9.0/scottyctl-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7f85674fefe53cc0d47c7a2e7c7e1355a3af4f90d5467538df36d1db6a416ca0"
  end

  def install
    if build.head?
      system "cargo", "install", "--path", "scottyctl", "--bin", "scottyctl", "--root", prefix
    else
      bin.install "scottyctl"
    end
  end

  test do
    system "#{bin}/scottyctl", "--help"
  end
end
