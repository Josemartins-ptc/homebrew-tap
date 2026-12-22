# Written by each release of Atelier, from packaging/tap/atelier.rb.in in its repository.
# Change it there, not here.
class Atelier < Formula
  desc "Terminals you arrange freely, each aware of its Claude Code session"
  homepage "https://github.com/Josemartins-ptc/homebrew-tap/blob/main/Atelier.md"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-aarch64-apple-darwin.tar.gz"
      sha256 "91d17fda83da44a3e859856dd03e7eaeda8cb8f5698ba6cea4bd6c34a2d0d728"
    end
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-apple-darwin.tar.gz"
      sha256 "8fa7213134caaadaefb7d41dd185a7a30efffd37b71b184d3cbccaff7582a67c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Josemartins-ptc/homebrew-tap/releases/download/atelier-v#{version}/atelier-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65784be4d4db9efc6f9d22230b0b2c441cb7295082c5cc7893f93aebbc153009"
    end
  end

  def install
    # Side by side: Atelier looks for the hook program beside itself.
    bin.install "atelier", "atelier-hook"
    prefix.install "LICENSE-Inter.txt", "LICENSE-Hack.md"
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
