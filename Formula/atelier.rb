# Written by each release of Atelier, from packaging/tap/atelier.rb.in in its repository.
# Change it there, not here.
class Atelier < Formula
  desc "Terminals you arrange freely, each aware of its Claude Code session"
  homepage "https://github.com/Josemartins-ptc/homebrew-tap/blob/main/Atelier.md"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-aarch64-apple-darwin.tar.gz"
      sha256 "160898f0b54738856506b6e03af041fad481098d496c3bfe4312b76c2413616d"
    end
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-apple-darwin.tar.gz"
      sha256 "ed15af4e4f7dd8d93b069230d6dd70d3797b630aa9ffb845f425c2569e6eea09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb7b6fad4018fd9aa7473f5d9084d1c4d028272c205c0fccb50f76499feba08e"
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
