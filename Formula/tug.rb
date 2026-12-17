class Tug < Formula
  desc "Local proxy that pools Claude and Codex accounts across coding-agent sessions"
  homepage "https://github.com/nazimamin/tug"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nazimamin/tug/releases/download/v0.2.0/tug-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "927c6aa5efb834be7d15c223c3b8617f161572504ba8f7baf1c485d3f837b8e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nazimamin/tug/releases/download/v0.2.0/tug-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45ff3e45ffb2badfffea58fc7f75c3bc60b70fe4fd9312bf93ee59de231dbbb4"
    end

    on_intel do
      url "https://github.com/nazimamin/tug/releases/download/v0.2.0/tug-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f04ecf669a3080b2e7dc806f0f2710d86c8ca9cb9744860cc3019dd1fc1cb0e"
    end
  end

  def install
    bin.install "tug"
    doc.install "README.md", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      To finish setting up Tug, run:
        tug setup
    EOS
  end

  test do
    assert_match "tug #{version}", shell_output("#{bin}/tug --version")
  end
end
