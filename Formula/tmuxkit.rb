class Tmuxkit < Formula
  include Language::Python::Virtualenv

  desc "Opinionated tmux setup for git worktrees and coding agents"
  homepage "https://github.com/wmxscott/tmuxkit"
  url "https://github.com/wmxscott/tmuxkit/archive/refs/tags/v1.3.1.tar.gz"
  sha256 "b068a9a72a2b7839727ce98f4eafa9b10fb29f4b232fbdf189f7210a1ddbc9fb"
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
