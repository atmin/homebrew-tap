class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.16.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.16.0/memcore-darwin-arm64", using: :nounzip
      sha256 "7fc9ad512ea91061982c5d9df86062f147e60d13f77474bb857aa5242dba0264"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.16.0/memcore-darwin-amd64", using: :nounzip
      sha256 "acb43737bd442c7fd0438548526d941f39bd5d015f484de6ada10c44823799cb"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.16.0/memcore-linux-arm64", using: :nounzip
      sha256 "a95a2d4d7f10f50cf98dc85b08af74a1c3a1704bd1ef2bfb6e6b0e8d44d2bf5f"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.16.0/memcore-linux-amd64", using: :nounzip
      sha256 "e38b7f59ae8a58df05bc6543bb394c38f6a40d4897bcf3e72f9def6b09014dbe"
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
