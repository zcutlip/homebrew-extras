class BrewFile < Formula
  desc "Manage Brewfiles for Homebrew"
  homepage "https://github.com/rcmdnk/homebrew-file/"
  # Temporary: 10.2.2 with the fix from PR #411 applied, pinned until the PR
  # is merged. https://github.com/rcmdnk/homebrew-file/pull/411
  url "https://github.com/rcmdnk/homebrew-file/archive/refs/tags/v4.4.1.tar.gz"
  version "10.2.2"
  sha256 "4eff76aa8abff0cd2843e200beb68a27beace5f3c0d11ddb57616aeab625b9e2"
  license "MIT"

  option "without-completions", "Disable bash/zsh completions"

  def install
    bin.install "bin/brew-file"
    rm_f etc/"brew-wrap.default"
    rm_f etc/"brew-wrap"
    rm_f etc/"brew-wrap.fish"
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
