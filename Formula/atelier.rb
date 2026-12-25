# Written by each release of Atelier, from packaging/tap/atelier.rb.in in its repository.
# Change it there, not here.
class Atelier < Formula
  desc "Terminals you arrange freely, each aware of its Claude Code session"
  homepage "https://github.com/Josemartins-ptc/homebrew-tap/blob/main/Atelier.md"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-aarch64-apple-darwin.tar.gz"
      sha256 "23e70496ac6c9531d224191be01d15d7efd23056bbd4f109bac85fbcd5e7ce99"
    end
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-apple-darwin.tar.gz"
      sha256 "c443df071e65b9906a84c392df0f59051a43b1a48e116b1c89e22250f0d8fcbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "289cfea2435431cb756ce8cdcdd1f1264154ddb9cf6c52362fec0b36b11e28b2"
    end
  end

  def install
    # Side by side: Atelier looks for the hook program beside itself.
    bin.install "atelier", "atelier-hook"
    prefix.install "LICENSE-Inter.txt", "LICENSE-Hack.md", "LICENSE-NerdFonts.txt"
  end

  def caveats
    <<~EOS
      Start it with `atelier`. The first start adds it to your applications.
      Then open Settings and press Connect, so Claude Code tells it what each session does.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atelier --version")
    assert_predicate bin/"atelier-hook", :executable?
  end
end
