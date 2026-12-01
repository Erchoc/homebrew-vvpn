class Lidctl < Formula
  desc "Zero-dependency macOS CLI for lid state, clamshell sleep, and auto-lock"
  homepage "https://github.com/Erchoc/lidctl"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Erchoc/lidctl/releases/download/v#{version}/lidctl-macos-universal"
      sha256 "4b3d4872b085b8f0a0f35a9485ff7da30d72a45629e513bfd2f97a1f03867bd8"
    end

    on_intel do
      url "https://github.com/Erchoc/lidctl/releases/download/v#{version}/lidctl-macos-universal"
      sha256 "4b3d4872b085b8f0a0f35a9485ff7da30d72a45629e513bfd2f97a1f03867bd8"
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
