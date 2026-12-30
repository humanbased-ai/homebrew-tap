class Xny < Formula
  desc "Command-line client for XnY Cloud"
  homepage "https://docs.xny.ai/developer/cli"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.1/xny_0.4.1_darwin_arm64.tar.gz"
      sha256 "5e48a921654a92b128577d49ce6d44ccc2f63218e2bfd1e9f29f762502e58c3b"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.1/xny_0.4.1_darwin_amd64.tar.gz"
      sha256 "3423ae376d3d4639e11f27fc988cb27a5bdb45b0023a815dba809f20c7c0a30d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.1/xny_0.4.1_linux_arm64.tar.gz"
      sha256 "3e7c053532919d621cafc60ae46fada6689096a0de60ddc3335005d08cc0e03f"
    else
      url "https://github.com/humanbased-ai/homebrew-tap/releases/download/xny/v0.4.1/xny_0.4.1_linux_amd64.tar.gz"
      sha256 "b64a23bf5e706a0eaebcab41cc2142f2849850624f492884765a027de60bfc09"
    end
  end

  def install
    bin.install "xny"
  end

  test do
    assert_match "xny v#{version}", shell_output("#{bin}/xny version")
  end
end
