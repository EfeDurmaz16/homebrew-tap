class FabricNode < Formula
  desc "The fabric command: run the node, pair nodes, and make, run, suspend, move and resume jobs"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-aarch64-apple-darwin.tar.gz"
      sha256 "d8180fd2e89cc2a1ecc0f3a49c50a816b3fb449e46386cb8532a6fa18b451159"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-x86_64-apple-darwin.tar.gz"
      sha256 "139b599038c87e42c8b696bc47246f92952cd8de67ba2cee34ad9d0a77c79f5a"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.2.0/fabric-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91b631cc70237443ce3544236464a982821aa5cbd603d3e3596f2077a1837aae"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "fabric"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fabric"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fabric"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
