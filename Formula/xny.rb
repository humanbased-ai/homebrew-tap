class Xny < Formula
  desc "Command-line client for XnY Cloud"
  homepage "https://docs.xny.ai/developer/cli"
  version "0.3.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.3.9/xny_0.3.9_darwin_arm64.tar.gz"
      sha256 "eff5ad00cf00f3062d4d66b9489b9d323666d3537cfc0faa6bc75009dee95c79"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.3.9/xny_0.3.9_darwin_amd64.tar.gz"
      sha256 "3046483de60c2cae70c1ad214ad742910f411ea5ecf9f1118f09dce1571c3940"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.3.9/xny_0.3.9_linux_arm64.tar.gz"
      sha256 "6bd5580b9efa1a343162306c9fda2b90163a871a7caf09c536c34a13ec12ccbd"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.3.9/xny_0.3.9_linux_amd64.tar.gz"
      sha256 "075408a2a2f4f4c87df1bc03f2de7e0032015f0d891072d8313ad83c2c97738a"
    end
  end

  def install
    bin.install "xny"
  end

  test do
    assert_match "xny v#{version}", shell_output("#{bin}/xny version")
  end
end
