class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.1/oxipar-0.2.1-universal-apple-darwin.tar.gz"
      sha256 "1f5000342e90d2cbb6e66f6edb01c8fe429d954943be76f631b8a1e96c70d32f"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.1/oxipar-0.2.1-universal-apple-darwin.tar.gz"
      sha256 "1f5000342e90d2cbb6e66f6edb01c8fe429d954943be76f631b8a1e96c70d32f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.1/oxipar-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "718564119cafaa7ad81a298599db7e0886232dfd29ce6bef736dd0929b1612d2"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.2.1/oxipar-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b37bb975d145a6c63674207dfc723b586ebceb5206f17a1cc340cd58d1d24634"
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
