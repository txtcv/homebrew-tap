class Txtcv < Formula
  desc "Plaintext CV builder for software developers"
  homepage "https://github.com/txtcv/txtcv"
  url "https://github.com/txtcv/txtcv/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cdb9c7501cbd057e379021053c991e548f855e6b2b931d3becf1d9c7ed558fb5"
  head "https://github.com/txtcv/txtcv.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args, "."
  end

  test do
    system bin/"txtcv", "init"
    assert_path_exists testpath/"cv.yaml"
    assert_match "cv.yaml is valid JSON Resume.", shell_output("#{bin}/txtcv validate")

    (testpath/"invalid.json").write('{"basics":"invalid"}')
    assert_match "error:", shell_output("#{bin}/txtcv validate invalid.json 2>&1", 1)
  end
end
