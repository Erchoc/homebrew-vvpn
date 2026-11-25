class Hls2mp4 < Formula
  desc "Zero-dependency CLI that losslessly converts m3u8 (HLS) streams to MP4"
  homepage "https://github.com/Erchoc/hls2mp4"
  url "https://github.com/Erchoc/hls2mp4/releases/download/v0.1.0/hls2mp4-0.1.0-macos-arm64.tar.gz"
  sha256 "20f13bbf6c9adce47f7b3116dfe0c27b08a2026fc0eccaba9c3c184fc6d4108c"
  version "0.1.0"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hls2mp4"
  end

  test do
    assert_match "hls2mp4", shell_output("#{bin}/hls2mp4 --version")
  end
end
