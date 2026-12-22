class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.1/oxipar-0.1.1-universal-apple-darwin.tar.gz"
      sha256 "d0f3f9abf26a04db04e54f0bad216c586cbcc87f928c5855e34b0fb8b3ab453b"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.1/oxipar-0.1.1-universal-apple-darwin.tar.gz"
      sha256 "d0f3f9abf26a04db04e54f0bad216c586cbcc87f928c5855e34b0fb8b3ab453b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.1/oxipar-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0eeca13d317f92b4b928eba5e11978c71072eb465921d43ef7e6236f6c8d56e0"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.1/oxipar-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d213b2bc99358cf2bf62ab6a0e15957581e81aba8edcb1e87cd7acc64e1699a3"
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
