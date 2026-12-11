class Verdict < Formula
  desc "Gate CI on load-test regressions (k6, JMeter)"
  homepage "https://github.com/beyzaelbeyoglu/verdict-releases"
  url "https://github.com/beyzaelbeyoglu/verdict-releases/releases/download/v0.3.2/verdict-0.3.2.jar"
  sha256 "bf4b0b7322ab05185f1b872a51e92a219e2624575a84862444593b3c1fa2e8ae"
  depends_on "openjdk@21"

  def install
    libexec.install "verdict-#{version}.jar" => "verdict.jar"
    bin.write_jar_script libexec/"verdict.jar", "verdict", java_version: "21"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict --version")
  end
end
