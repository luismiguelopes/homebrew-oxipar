class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.3/oxipar-0.2.3-universal-apple-darwin.tar.gz"
      sha256 "afa9d9fef831b85e03d12f01e3d7c9a4292756a3eb42d23fb4988acb2c08f769"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.3/oxipar-0.2.3-universal-apple-darwin.tar.gz"
      sha256 "afa9d9fef831b85e03d12f01e3d7c9a4292756a3eb42d23fb4988acb2c08f769"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.3/oxipar-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9b45acbcdcd90b4a46abbf95aa9d094406e60ef0f6f3e903e7cc2b30a832b36"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.3/oxipar-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7be9c21f8b5dff6d9e5bb9b2545f9d8430ca1cd1ecd220b8064e8fa85c1152d"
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
