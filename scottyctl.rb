class Scottyctl < Formula
  desc "CLI tool for Scotty"
  homepage "https://github.com/factorial-io/scotty"
  version "v0.8.0"

  head do
    url "https://github.com/factorial-io/scotty.git", branch: "next"
    depends_on "rust" => :build
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/factorial-io/scotty/releases/download/v0.8.0/scottyctl-aarch64-apple-darwin.tar.gz"
      sha256 "4f21189772b9a323f19dc31ffd799bcfcfaeab860f324d4fb81e4e9c23c321f8"
    elsif Hardware::CPU.intel?
      url "https://github.com/factorial-io/scotty/releases/download/v0.8.0/scottyctl-x86_64-apple-darwin.tar.gz"
      sha256 "100d1456b4a67ff64c22e15ce55f0f69f8b26ea9e2e0841a1793d8340398a0cc"
    end
  end

  on_linux do
    url "https://github.com/factorial-io/scotty/releases/download/v0.8.0/scottyctl-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ddae15a75b5d360cfa68637c0b9427c073e67d386f8be6508310a531fe377527"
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
