class BrewFile < Formula
  desc "Manage Brewfiles for Homebrew"
  homepage "https://github.com/rcmdnk/homebrew-file/"
  # Temporary: 10.2.2 with the fix from PR #411 applied, pinned until the PR
  # is merged. https://github.com/rcmdnk/homebrew-file/pull/411
  url "https://github.com/rcmdnk/homebrew-file/archive/refs/tags/v10.2.3.tar.gz"
  version "10.2.2"
  sha256 "96464306a2a8af4dc32e921ea5f48c83dba872e6643e9b412c38dfbc7df0ab74"
  license "MIT"

  option "without-completions", "Disable bash/zsh completions"

  def install
    bin.install "bin/brew-file"
    rm etc/"brew-wrap.default", force: true
    rm etc/"brew-wrap", force: true
    rm etc/"brew-wrap.fish", force: true
    (prefix/"etc").install "etc/brew-wrap"
    (prefix/"etc").install "etc/brew-wrap.fish"
    if build.with? "completions"
      bash_completion.install "etc/bash_completion.d/brew-file"
      zsh_completion.install "share/zsh/site-functions/_brew-file"
    end
  end

  test do
    system "brew", "file", "help"
  end
end
