class Tmuxkit < Formula
  include Language::Python::Virtualenv

  desc "Opinionated tmux setup for git worktrees and coding agents"
  homepage "https://github.com/wmxscott/tmuxkit"
  url "https://github.com/wmxscott/tmuxkit/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "26bc677587a14a8506fc74f0b8a946d354dcac98cd19ed0ba1b4cd9f7c7556a1"
  license "MIT"
  head "https://github.com/wmxscott/tmuxkit.git", branch: "main"

  depends_on "fzf"
  depends_on "python@3.14"
  depends_on "tmux"
  depends_on "wmxscott/tap/hotbar"
  depends_on "wmxscott/tap/switchboard"
  depends_on "wmxscott/tap/wkt"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "tmuxkit #{version}", shell_output("#{bin}/tmuxkit --version")
  end
end
