class Wordchains < Formula
  desc "Solver for Lewis Carroll's Doublets (word ladder) puzzle"
  homepage "https://github.com/muchq/MoonBase/tree/main/domains/games/apps/wordchains"
  license "MIT"

  if OS.mac?
    url "https://github.com/muchq/MoonBase/releases/download/wordchains-v0.1.6/wordchains-0.1.6-aarch64-apple-darwin.tar.gz"
    sha256 "e474eeb0c218c1216992007cfb41eac3c51b295031f687a4aaba5c9175bffe6c"
  elsif OS.linux?
    url "https://github.com/muchq/MoonBase/releases/download/wordchains-v0.1.6/wordchains-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4e48ed7b70ed4f07228623bc464ad390724f70cc18e070a5e697be99b667dcd9"
  end

  # For development: build from source instead of downloading a release
  # To use: `brew install --build-from-source ./Formula/wordchains.rb`
  head do
    url "https://github.com/muchq/MoonBase.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "domains/games/apps/wordchains")
      mv bin/"wordchains-bin", bin/"wordchains"
    else
      bin.install "wordchains"
    end
  end

  test do
    assert_match "wordchains", shell_output("#{bin}/wordchains --help")
  end
end
