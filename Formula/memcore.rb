class Memcore < Formula
  desc "Long-term memory for coding agents"
  homepage "https://memco.re"
  version "0.19.0"

  on_macos do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.19.0/memcore-darwin-arm64", using: :nounzip
      sha256 "60970510c668f757c3584b9ee3e0cf0c2f4120e3465b619c4caaba86b6b21e1d"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.19.0/memcore-darwin-amd64", using: :nounzip
      sha256 "ac793172d227c81045b0a306a23e7060427acf18bb632b96f4310d759b93fe74"
      depends_on arch: :x86_64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/atmin/memcore/releases/download/v0.19.0/memcore-linux-arm64", using: :nounzip
      sha256 "721c56d528bc1cbf437b4183a138497dd04c3a7b4c6efb86c87bb871a3191336"
      depends_on arch: :arm64
    end
    on_intel do
      url "https://github.com/atmin/memcore/releases/download/v0.19.0/memcore-linux-amd64", using: :nounzip
      sha256 "39a387bed8f0c301ae58fa81dc397b666f1cc4cbc1c8dc026056aac2311c175f"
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
