class Lidctl < Formula
  desc "Zero-dependency macOS CLI for lid state, clamshell sleep, and auto-lock"
  homepage "https://github.com/Erchoc/lidctl"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Erchoc/lidctl/releases/download/v#{version}/lidctl-macos-universal"
      sha256 "834b7ea6bae58651d18bc4f9be3b0122a1d87d9d2c0a3bc7cb51331e0ab42b9a"
    end

    on_intel do
      url "https://github.com/Erchoc/lidctl/releases/download/v#{version}/lidctl-macos-universal"
      sha256 "834b7ea6bae58651d18bc4f9be3b0122a1d87d9d2c0a3bc7cb51331e0ab42b9a"
    end
  end

  def install
    binary = stable.url.split("/").last
    bin.install binary => "lidctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lidctl --version")
  end
end
