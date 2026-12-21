class FabricSync < Formula
  desc "Push and pull a working tree, with its uncommitted work and its caches, to a directory or over SSH or Herdr"
  homepage "https://github.com/EfeDurmaz16/fabric"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-sync-aarch64-apple-darwin.tar.gz"
      sha256 "79fba93eabee65821d122bb0f072a6661a9d069087c190a4974a14e7e3e90ef8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-sync-x86_64-apple-darwin.tar.gz"
      sha256 "b1888d2e2f5f377d74941dd4391f22d9786a4c98af4c18b66fb1544fd5b4bf0d"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/EfeDurmaz16/fabric/releases/download/v0.5.0/fabric-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db72df757d6d701ff619dfadc9078f76dbb4d7f290a3f82a27d61546c1bee659"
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
