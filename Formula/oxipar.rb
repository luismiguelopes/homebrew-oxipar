class Oxipar < Formula
  desc "Fast PAR2 (Parchive) tool: create, verify and repair recovery sets"
  homepage "https://github.com/luismiguelopes/oxipar"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    # One universal binary serves both architectures.
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.0/oxipar-0.1.0-universal-apple-darwin.tar.gz"
      sha256 "647da4dbe946207972131f3e802679d0cd723e800c633ee822a6f2068952bfe3"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.0/oxipar-0.1.0-universal-apple-darwin.tar.gz"
      sha256 "647da4dbe946207972131f3e802679d0cd723e800c633ee822a6f2068952bfe3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.0/oxipar-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34a96fa7b9c7d35c8fb61d256de84a19a4133727eef9977bd3454700cac8190d"
    end
    on_arm do
      url "https://github.com/luismiguelopes/oxipar/releases/download/v0.1.0/oxipar-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8982c32e25e02385c299dc58d312f61fa513a7813686aae97e891e19f4b97f4a"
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
