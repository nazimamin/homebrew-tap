class Tug < Formula
  desc "Local proxy that pools Claude and Codex accounts across coding-agent sessions"
  homepage "https://github.com/nazimamin/tug"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nazimamin/tug/releases/download/v0.1.0/tug-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c333ebd587ad2cbd2f5e466798a333be2ef77da9bef58bb7748a84403594687f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nazimamin/tug/releases/download/v0.1.0/tug-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d70bec2ea773d35c5e9a594dd3ca4d184bdf9f2eb5d72628f16af332618d6f9"
    end

    on_intel do
      url "https://github.com/nazimamin/tug/releases/download/v0.1.0/tug-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d4d157a3252448f455c6992f1ba78f3cdee55849686582d84412444d99c6730"
    end
  end

  def install
    bin.install "tug"
    doc.install "README.md", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "tug #{version}", shell_output("#{bin}/tug --version")
  end
end
