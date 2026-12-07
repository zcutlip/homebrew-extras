class BrewFile < Formula
  desc "Manage Brewfiles for Homebrew"
  homepage "https://github.com/rcmdnk/homebrew-file/"
  # Temporary: 10.2.2 with the fix from PR #411 applied, pinned until the PR
  # is merged. https://github.com/rcmdnk/homebrew-file/pull/411
  url "https://github.com/rcmdnk/homebrew-file/archive/4e7ed92f68da6d06a76399fd64e2013dba03f073.tar.gz"
  version "10.2.2"
  sha256 "0a77763248937208f1c6b5a9908e2c84cd72c1f8fd1cbec01cb5dac578261116"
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
