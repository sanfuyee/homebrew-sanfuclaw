class Sanfuclaw < Formula
  desc "Local-first personal AI agent for terminal, web, and chat platforms"
  homepage "https://github.com/sanfuyee/sanfuclaw"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.1/sanfuclaw-macos-arm64"
      sha256 "0724e9df904d633884e854f6d470c5bf86c510c67e800a13e340699096ad8fe0"
    end
  end

  on_linux do
    url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.1/sanfuclaw-linux-x86_64"
    sha256 "e7c661cbdc4db71685568430d735e1a762a4bd96b7e50ea1823ad32d046a7b82"
  end

  def install
    binary_name = OS.mac? ? "sanfuclaw-macos-arm64" : "sanfuclaw-linux-x86_64"
    bin.install binary_name => "sanfuclaw"
  end

  def caveats
    <<~EOS
      Run the interactive setup wizard to pick an LLM provider, paste your
      API key, and configure channels:

        sanfuclaw setup

      Then start chatting in the terminal:

        sanfuclaw start

      Project home: https://github.com/sanfuyee/sanfuclaw
    EOS
  end

  test do
    # __version__ is now sourced from pyproject.toml via importlib.metadata,
    # so the binary's self-reported version matches `version` exactly.
    assert_match "sanfuclaw v#{version}", shell_output("#{bin}/sanfuclaw version")
  end
end
