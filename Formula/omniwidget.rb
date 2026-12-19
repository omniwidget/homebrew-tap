class Omniwidget < Formula
  desc "Turn one semantic HTML widget into native widgets across macOS, iOS, Raycast, and MCP Apps"
  homepage "https://omniwidget.github.io/omniwidget/"
  url "https://github.com/omniwidget/omniwidget/releases/download/v0.1.0/omniwidget-0.1.0-macos-arm64.tar.gz"
  sha256 "ac065db69466da7a63a0d28353cc6f9c351c9223e06258acf304503b64d49953"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "bin/omniwidget", "bin/widgetd", "bin/omniwidget-mcp", "bin/owrender", "bin/omniwidget-companion"
    (share/"omniwidget").install "share/omniwidget/preview.html"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/omniwidget --version").strip
    assert_equal version.to_s, shell_output("#{bin}/widgetd --version").strip
    assert_match "omniwidget setup will:", shell_output("#{bin}/omniwidget setup --dry-run")
  end
end
