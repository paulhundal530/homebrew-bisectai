class BisectAi < Formula
  desc "Automated Git regression investigation with AI root-cause and verified fixes"
  homepage "https://github.com/paulhundal530/bisect-ai"
  url "https://github.com/paulhundal530/bisect-ai/releases/download/v0.1.0/bisectai-0.1.0.jar"
  version "0.1.0"
  sha256 "319a4c7921e3e4361938e003f793d0f6380ab8141d58d76d95f17eff7835b766"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    libexec.install "bisectai-#{version}.jar" => "bisect-ai.jar"
    # Generates bin/bisect-ai, which execs the dependency's Java 21 with -jar.
    bin.write_jar_script libexec/"bisect-ai.jar", "bisect-ai", java_version: "21"
  end

  test do
    assert_match "bisectai", shell_output("#{bin}/bisect-ai --version")
  end
end
