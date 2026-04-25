class Sanfuclaw < Formula
  desc "Local-first personal AI agent for terminal, web, and chat platforms"
  homepage "https://github.com/sanfuyee/sanfuclaw"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.0/sanfuclaw-macos-arm64"
      sha256 "b78daebc35f0b29b26aabc7298e22083e74a5e8eaacf4430621ff3142e83490c"
    end
  end

  on_linux do
    url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.0/sanfuclaw-linux-x86_64"
    sha256 "bc8c732e00dae5a98b54648d2962f01bc0c56fdaa7e099ad2fc283c811f3b61e"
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
