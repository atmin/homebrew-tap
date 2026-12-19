class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.23.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.23.0/memcore-darwin-arm64", using: :nounzip
      sha256 "60515e864c685bec9b5c20e5fb8b2138d898d06993ee6017b80ae65dd04cefc1"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.23.0/memcore-darwin-amd64", using: :nounzip
      sha256 "5094970798594cb8e3d509897f48560cb5e006365874ed12814db03ee3b79c28"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.23.0/memcore-linux-arm64", using: :nounzip
      sha256 "0d54dff6368c40d8cc17a29c2d58bc2fd1a5d1be245d09c14318aba3dd6d5e25"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.23.0/memcore-linux-amd64", using: :nounzip
      sha256 "3a6511fcfc1bbc55c4737649a3134b936752f3692db98ecc7a270e9deb0a184a"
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
