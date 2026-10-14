class Carry < Formula
  desc "Your container's tools and config, from any S3 bucket"
  homepage "https://github.com/muthuishere/carry"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    # No prebuilt macOS binaries in v0.1.1: build from the tagged source.
    url "https://github.com/muthuishere/carry/archive/refs/tags/v0.1.1.tar.gz"
    sha256 "b8a2c34a6bf9f806f67b806bdfefe092d109bbde2915bcfe7122344d195f7c66"
    depends_on "rust" => :build
  end

  on_linux do
    on_intel do
      url "https://github.com/muthuishere/carry/releases/download/v0.1.1/carry-linux-amd64"
      sha256 "ddbc0ea003c1df7c388c8aa17b0858afaa51d702f12cc9c2289e64c3324e2597"
    end
    on_arm do
      url "https://github.com/muthuishere/carry/releases/download/v0.1.1/carry-linux-arm64"
      sha256 "58ab6463f01d70826c921f22839f6efc28c2c0478f49af72de393efb1cd162f8"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args
    else
      bin.install Dir["carry-linux-*"].first => "carry"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carry --version")
  end
end
