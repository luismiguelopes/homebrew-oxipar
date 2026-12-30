class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.5/oxipar-0.2.5-universal-apple-darwin.tar.gz"
      sha256 "f88eed276de0b721d5069574356582f205e5f7b09477938c442532c50735033a"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.5/oxipar-0.2.5-universal-apple-darwin.tar.gz"
      sha256 "f88eed276de0b721d5069574356582f205e5f7b09477938c442532c50735033a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.5/oxipar-0.2.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40faf147af6773690852df2f4f86559e221781e612357ec40c5b606efd4c7476"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.5/oxipar-0.2.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "539ca14e434264e48efd4e197a903c5c3fe4eb3e23e900c7095296f742e0f258"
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
