class Runtree < Formula
  desc "Worktree-aware local stack orchestrator with PTY panes, proxy, and TUI"
  homepage "https://github.com/chandruscm/runtree"
  version "0.1.0-alpha.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c9de4d8a132f829e8acbf4003c32824317875bcb11db2f1531e6d4bbd0d9ab98"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6e214437ac089981775e55b909f9a7543c5b5ffbd4057ec10e91b0611ef727c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba3b05582010a0b486ee53f66a05bb1fb422e78120cb5b84a1b3920ce0a5740e"
    end
    on_intel do
      url "https://github.com/chandruscm/runtree/releases/download/v#{version}/runtree-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0b37edfe28d2f0fba7af06176a45d37eb3a4573bc09e99e501037ec74425a2a"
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
