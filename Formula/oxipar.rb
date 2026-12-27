class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.4/oxipar-0.2.4-universal-apple-darwin.tar.gz"
      sha256 "5ba239ad87831f4dc408920fb20af2ef5b24a5fee75bfeb9b24c3d31d8992b68"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.4/oxipar-0.2.4-universal-apple-darwin.tar.gz"
      sha256 "5ba239ad87831f4dc408920fb20af2ef5b24a5fee75bfeb9b24c3d31d8992b68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.4/oxipar-0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f4afbe74db81ed1ff28589885c788f3fb0a8c9a3f3296a24ad533c21a2a60d20"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.4/oxipar-0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdff9e3ac4eea5db2e5ee74d69d1291fce0cfb2bf0b2969b41b755abf78f6c49"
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
