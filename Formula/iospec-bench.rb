# Homebrew formula for iospec-bench, filled in by scripts/homebrew-formula.sh from this template.
# The filled copy goes to the IOSpec/homebrew-tap repo as Formula/iospec-bench.rb (docs/dev/release.md,
# "Release the CLI"). Change this template, not the tap's copy.
class IospecBench < Formula
  desc "Speed test for local Ollama models on Apple silicon Macs"
  homepage "https://iospec.app"
  url "https://iospec.app/downloads/iospec-bench/iospec-bench-0.1.0.zip"
  sha256 "2c09161dca7d9624c9504aa75cff9ac9e49df44991912d10cecab368afced61f"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "iospec-bench"
  end

  test do
    assert_match "iospec-bench 0.1.0", shell_output("#{bin}/iospec-bench --version")
  end
end
