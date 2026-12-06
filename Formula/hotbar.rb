class Hotbar < Formula
  include Language::Python::Virtualenv

  desc "Keyboard toolbar for tmux that opens your tools in popups"
  homepage "https://github.com/wmxscott/hotbar"
  url "https://github.com/wmxscott/hotbar/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "5cccc1e0c6e642b072f2b9b90ccc8bfa4ffd2700d383aa565ccd0908960725cb"
  license "MIT"
  head "https://github.com/wmxscott/hotbar.git", branch: "main"

  depends_on "fzf"
  depends_on "python@3.14"
  depends_on "tmux"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "hotbar #{version}", shell_output("#{bin}/hotbar --version")
  end
end
