class FabricSync < Formula
  desc "Push and pull a working tree, with its uncommitted work and its caches, to a directory or over SSH"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-sync-aarch64-apple-darwin.tar.gz"
      sha256 "ca8602661505b2dea60d3ad07efee9f9d54363e11595dd8a8278d8ed12c78d61"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-sync-x86_64-apple-darwin.tar.gz"
      sha256 "770cbae443f198bb05a0c2ef7824d9ef39be099d3069a595f9c3ed2ed6aa73de"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.1.0/fabric-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "effa83a8753b029da032bc31fc5c330e616dab6fcda97849a1daab3ae3056d33"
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
      bin.install "fabric-sync"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fabric-sync"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fabric-sync"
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
