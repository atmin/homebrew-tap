class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.17.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.17.0/memcore-darwin-arm64", using: :nounzip
      sha256 "dc02e57717c7afe5a555b7bb3e9c98d7e7ca8b2008e7339a2a0842c5134aeeca"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.17.0/memcore-darwin-amd64", using: :nounzip
      sha256 "bc4514a1bde5eaf7ea4d0a6e8fea0298d6b2b73370556f46d15622c8c5f46a42"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.17.0/memcore-linux-arm64", using: :nounzip
      sha256 "dc5f31629482d5b557585cea1f7d72f40d599343a99ee2969f96bc3e90dc5b79"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.17.0/memcore-linux-amd64", using: :nounzip
      sha256 "1aaf266660bcf7a8cc00646452e9dcf92758d93332041f149c10d3c930834421"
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
