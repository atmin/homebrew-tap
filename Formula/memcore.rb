class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.15.0/memcore-darwin-arm64", using: :nounzip
      sha256 "a6e4e4ea099f3e326d6ed43f19511cdda2454e0870e8abd78aa0f16b65ba59a9"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.15.0/memcore-darwin-amd64", using: :nounzip
      sha256 "eb738d4789f94c58d38228fe722f6e5e742683a0b9c130ee66af459fa50ea7f6"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.15.0/memcore-linux-arm64", using: :nounzip
      sha256 "8a1207612d80a10c84b3519633f7d58c35ccc6ab1d7dbf85cee29f98ba890608"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.15.0/memcore-linux-amd64", using: :nounzip
      sha256 "e17787b61b675b08e97cce7833295fad75d5166b55661ae02ed173b3bcb7c39e"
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
