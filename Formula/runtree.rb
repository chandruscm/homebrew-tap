class Runtree < Formula
  desc "Worktree-aware local stack orchestrator with PTY panes, proxy, and TUI"
  homepage "https://github.com/chandruscm/runtree"
  version "0.1.0-alpha.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0c327e797070a453b835c0f803ef6e844a733b5b05e0d2bd9a3d1069e10cba0f"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9e85b0ee1edbde253c64145d630b34b2fbd3c2a187c350e60c1d7be3292a449f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa1c53880f6d7f3f36a8a6ada010954964fb8bbea97c4665f85f8cffca90918d"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e99e518cef7b4e122e4aa2722da44d90e630a10ab186d4cf481833759359697f"
    end
  end

  def install
    bin.install "runtree"
    generate_completions_from_executable(bin/"runtree", "completion")
  end

  def caveats
    <<~EOS
      Quick start:
        • In a repo that already has runtree.yaml: run `runtree init` (teammate onboarding) or `runtree wt setup --from-example && runtree start`
        • In a new repo: run `runtree init` to copy the AI setup prompt or scaffold runtree.yaml
        • Personal machine preferences (Proxyman, preferred DB client like TablePlus/DBeaver): ~/.runtree/config.yaml
        • Optional local HTTPS trust: run `runtree daemon tls trust`
    EOS
  end

  test do
    assert_match "runtree", shell_output("#{bin}/runtree --version")
  end
end
