# Written by each release of Atelier, from packaging/tap/atelier.rb.in in its repository.
# Change it there, not here.
class Atelier < Formula
  desc "Terminals you arrange freely, each aware of its Claude Code session"
  homepage "https://github.com/Josemartins-ptc/homebrew-tap/blob/main/Atelier.md"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-aarch64-apple-darwin.tar.gz"
      sha256 "f2dca097728f5a0e80ff09ec4d362564741d4b701a3b4e1e844484f020aff63b"
    end
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-apple-darwin.tar.gz"
      sha256 "90d00d605e7061b0af397c8650e6b0d74b830b0a107861f4217fa0c53fc90f64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c34ac0f281c64b57a78a492d8e3388ae23d9fdcd6554bea578eb6675a933881f"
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
