class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.0/oxipar-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "612bc3c582dbd9c27485fb510b5f8899e3a552531b538f8040d8a32963991fed"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.0/oxipar-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "612bc3c582dbd9c27485fb510b5f8899e3a552531b538f8040d8a32963991fed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.0/oxipar-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "225c0b2bc3048a84c64a93c5c9e0aa9e0478081f2e983ca738772f960cdbb8cb"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.0/oxipar-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f08e3fbf88f437ab4fe8e6cc555eecdca517c124882bdc9b3aa3909da0702153"
    end
  end

  def install
    bin.install "oxipar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxipar --version")

    (testpath/"data.bin").write "oxipar test data\n" * 4096
    system bin/"oxipar", "create", "-q", "set.par2", "data.bin"
    system bin/"oxipar", "verify", "-q", "set.par2"

    File.open(testpath/"data.bin", "r+b") { |f| f.write "damaged" }
    shell_output("#{bin}/oxipar verify -q set.par2", 1)
    system bin/"oxipar", "repair", "-q", "set.par2"
    assert_equal "oxipar test data\n" * 4096, (testpath/"data.bin").read
  end
end
