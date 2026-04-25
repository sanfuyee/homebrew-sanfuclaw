class Sanfuclaw < Formula
  desc "Local-first personal AI agent for terminal, web, and chat platforms"
  homepage "https://github.com/sanfuyee/sanfuclaw"
  version "0.3.0-rc2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.0-rc2/sanfuclaw-macos-arm64"
      sha256 "49ccbb44f1513a8a3a58b260d38c4b0d46bdbd069b3243676d35062c14737bf8"
    end
  end

  on_linux do
    url "https://github.com/sanfuyee/sanfuclaw/releases/download/v0.3.0-rc2/sanfuclaw-linux-x86_64"
    sha256 "69ac177b080e154865ecdfdec29dce2d23b1916e8725a8313d18160bb1859b83"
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
    # Loose match: the binary's reported version may lag the formula's
    # `version` until __version__ in __init__.py / pyproject.toml is
    # bumped in lockstep with the git tag. We just verify it runs.
    assert_match(/sanfuclaw v\d/, shell_output("#{bin}/sanfuclaw version"))
  end
end
