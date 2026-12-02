class Strapped < Formula
  desc "Compile YAML machine recipes into one plain POSIX /bin/sh script"
  homepage "https://strapped.azohra.com"
  url "https://github.com/azohra/strapped.sh/releases/download/v2.0.0/strapped", using: :nounzip
  sha256 "3d5fc498586ff035b43cc19dca78d632220b4c00a8f2c5ab6daf11767b34cbfe"
  license "MIT"

  depends_on "azohra/tools/ysh"

  def install
    bin.install "strapped"
  end

  test do
    assert_equal "strapped #{version}", shell_output("#{bin}/strapped --version").strip
    (testpath/"box.yml").write("dirs:\n  - path: ~/demo\n")
    script = shell_output("#{bin}/strapped compile #{testpath}/box.yml")
    assert_match "#!/bin/sh", script
    assert_match "mkdir -p", script
  end
end
