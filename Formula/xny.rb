class Xny < Formula
  desc "Command-line client for XnY Cloud"
  homepage "https://docs.xny.ai/developer/cli"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.0/xny_0.4.0_darwin_arm64.tar.gz"
      sha256 "6b06c926fc27ed0c87b3a457054202715f537a5b39edb5160685329cad69eaf7"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.0/xny_0.4.0_darwin_amd64.tar.gz"
      sha256 "ea1d4975d6ca08864c4444df70e08477d1f080ea9295a13d99fc102ce9433cd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.0/xny_0.4.0_linux_arm64.tar.gz"
      sha256 "afdf3aa78b4d45340dda85663fb07b1c5ffbde625ef7f4ddd5bb4204e8cb828a"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.0/xny_0.4.0_linux_amd64.tar.gz"
      sha256 "a657560ed4d98ffa3d5cf584e6d97e701eea887573873fa1743941a0f497c4d2"
    end
  end

  def install
    bin.install "xny"
  end

  test do
    assert_match "xny v#{version}", shell_output("#{bin}/xny version")
  end
end
