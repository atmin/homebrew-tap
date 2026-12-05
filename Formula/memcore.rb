class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.16.1"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.16.1/memcore-darwin-arm64", using: :nounzip
      sha256 "890a70c7e22a9074078cbd66bef297e830d494a4f38e89522180a2771ba75727"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.16.1/memcore-darwin-amd64", using: :nounzip
      sha256 "9fcf35ae74ad4ec9508b497b4700c8b8a25c87194cbfc5857934d74154dfa51e"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.16.1/memcore-linux-arm64", using: :nounzip
      sha256 "351d521001496d9f18427a917cff8e28c812e88a4c1a7098be3ed5bf64940dc5"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.16.1/memcore-linux-amd64", using: :nounzip
      sha256 "0b2f85133ca67baf8470b51a0db4bb91eb1fb49b923855696a1b6c695b1c112f"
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
