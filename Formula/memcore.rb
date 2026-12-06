class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.18.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.18.0/memcore-darwin-arm64", using: :nounzip
      sha256 "5850e18f46a1b97d4e62631d9c39875a38ac51d693c1d41951d9f0322a4c96ea"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.18.0/memcore-darwin-amd64", using: :nounzip
      sha256 "89d90d4d66e4e4362ba3bc2823579bc689a8fe8b1208bc6a763fdecea22f1899"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.18.0/memcore-linux-arm64", using: :nounzip
      sha256 "8a9bc25d478e7f76093c407afa200afc082290b461ffc3acc8d64a912f3c9748"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.18.0/memcore-linux-amd64", using: :nounzip
      sha256 "42fa5b55fa1e73d40e482addb79bec3eb62383339d284f8237d0a0ee21e5aeda"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install Dir["memcore-*"].first => "memcore"
    chmod 0555, bin/"memcore"
  end

  def caveats
    <<~EOS
      To add the application of the wiki, run this after the installation and after each upgrade:
        memcore ui --install
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/memcore version").split[1]
  end
end
