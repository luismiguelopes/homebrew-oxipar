class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.2/oxipar-0.2.2-universal-apple-darwin.tar.gz"
      sha256 "10278bc87dda39c70e5d0f4a39e9d32fe3877e16299585494c1a7fe7ef6d26fa"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.2/oxipar-0.2.2-universal-apple-darwin.tar.gz"
      sha256 "10278bc87dda39c70e5d0f4a39e9d32fe3877e16299585494c1a7fe7ef6d26fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.2/oxipar-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c2828647c39d96669515a48c386243330949b521ba7b3e78af9d3a0a4a07113"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.2/oxipar-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "478fdac1219c7e37bf3674a4dc610477065a6ed259446701b647cd2926918406"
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
