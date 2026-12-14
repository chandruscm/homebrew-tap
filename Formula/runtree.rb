class Runtree < Formula
  desc "Worktree-aware local stack orchestrator with PTY panes, proxy, and TUI"
  homepage "https://github.com/chandruscm/runtree"
  version "0.1.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "860e7773020664eed7066f89d3f88e402d7f6717983a06bbc30a1171e1a955c1"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1deb86ad397bd99de48f3a5df9352255a721ba8d70d47ccc3ac41192f385cb44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec6f774bc0e466827ec613a9dfcd23548f83aa48630bd89f0ed0a3b0d304f2c0"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ef89e78eb3da3cb912bc05520890ca90b35ae091e1317ef4d8659f921a8dd61"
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
