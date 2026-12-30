class Xny < Formula
  desc "Command-line client for XnY Cloud"
  homepage "https://docs.xny.ai/developer/cli"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.5.0/xny_0.5.0_darwin_arm64.tar.gz"
      sha256 "08c7738435b520307ac087d237aaa16379481adc377146f0f9ecb4a15cb10631"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.5.0/xny_0.5.0_darwin_amd64.tar.gz"
      sha256 "6dce0b67db52ffb58d7391087e9936dd6234817b3f0f6504d3f9e9f04740c8c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.5.0/xny_0.5.0_linux_arm64.tar.gz"
      sha256 "5f247c01808ff09341e6a8414b33d96b0be857e9710fc5a784c5c4799c0e528c"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.5.0/xny_0.5.0_linux_amd64.tar.gz"
      sha256 "c318cc803030c99bc49e9a7735e37477766f7ccaff8f6ff10c4641f8454c11e1"
    end
  end

  def install
    bin.install "xny"
  end

  test do
    assert_match "xny v#{version}", shell_output("#{bin}/xny version")
  end
end
