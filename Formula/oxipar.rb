class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.2/oxipar-0.1.2-universal-apple-darwin.tar.gz"
      sha256 "08526b45c8365df01a76b9db63db522349aa274640c4b0a7db02277e01c5da95"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.2/oxipar-0.1.2-universal-apple-darwin.tar.gz"
      sha256 "08526b45c8365df01a76b9db63db522349aa274640c4b0a7db02277e01c5da95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.2/oxipar-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5489da2e0106f8d2642ea3404d6b262724c87b6b484f433680e13ffbbfb7db3"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.2/oxipar-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4407b092e2852553a8b9275b4f285ec5e8106bb56b778b800b3e9cb29d82cebe"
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
