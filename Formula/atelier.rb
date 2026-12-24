# Written by each release of Atelier, from packaging/tap/atelier.rb.in in its repository.
# Change it there, not here.
class Atelier < Formula
  desc "Terminals you arrange freely, each aware of its Claude Code session"
  homepage "https://github.com/Josemartins-ptc/homebrew-tap/blob/main/Atelier.md"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-aarch64-apple-darwin.tar.gz"
      sha256 "2051f1eeb52e1c893e62b1146ceeba42f9120bb47d010691874417e92ec72a19"
    end
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-apple-darwin.tar.gz"
      sha256 "ccd8ac20c74f03b99e378a3646b56e08fb6dce0040c96a61973f42a1a45f2097"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5319fb254ce5aa0684bbb7f9a8b7ca0cd24f9788122c3af2ba1585af35cc14cc"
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
