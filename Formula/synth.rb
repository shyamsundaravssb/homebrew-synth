# typed: false
# frozen_string_literal: true

# Synth — intent-aware Git companion
# Homebrew formula for github.com/shyamsundaravssb/synth
#
# TO UPDATE THIS FORMULA FOR A NEW RELEASE:
#   1. Push a new version tag (e.g. v0.1.0) to GitHub
#   2. The release.yml workflow creates the release
#      and attaches archives with SHA256 hashes
#   3. Replace VERSION, url, and sha256 below with
#      values from the new release's checksums.txt

class Synth < Formula
  desc "Intent-aware Git companion — capture why changes happen"
  homepage "https://github.com/shyamsundaravssb/synth"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shyamsundaravssb/synth/"\
          "releases/download/v0.1.0/"\
          "synth_darwin_arm64.tar.gz"
      sha256 "887b5a5605a6336929ccfaca61789c2b19f87c0c62374d348170f5a145b72635"
    else
      url "https://github.com/shyamsundaravssb/synth/"\
          "releases/download/v0.1.0/"\
          "synth_darwin_amd64.tar.gz"
      sha256 "3eee09b6c512a9cc6d530838e2f0a361b51a33f127ce1d0da076e94bf1d2410a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shyamsundaravssb/synth/"\
          "releases/download/v0.1.0/"\
          "synth_linux_arm64.tar.gz"
      sha256 "effada215f22b41a5201767e2d8b36d5c1494736b5f751905bab80b351b60b65"
    else
      url "https://github.com/shyamsundaravssb/synth/"\
          "releases/download/v0.1.0/"\
          "synth_linux_amd64.tar.gz"
      sha256 "5de98fdeba8a6421750a397a631507d2df7a5acd0f7161033de826f47bc09980"
    end
  end

  def install
    bin.install "synth"
  end

  def caveats
    <<~EOS
      Synth requires a Git repository to work.
      Run in any Git repo:
        synth init

      For semantic search, download the embedding model
      (one-time, ~87MB):
        synth model download

      To start the background daemon:
        synth daemon start

      To install as a system service (auto-starts on login):
        synth daemon install-service

      Full documentation:
        https://github.com/shyamsundaravssb/synth
    EOS
  end

  test do
    system "#{bin}/synth", "--version"
  end
end
