class Antibody < Formula
  desc "The fastest shell plugin manager"
  homepage "https://github.com/mattmc3/antibody"
  url "https://github.com/mattmc3/antibody/archive/refs/tags/v7.2.0.tar.gz"
  sha256 "12e22a74ad4c0380cf5b14d1530e097d9955bd2a0ad4f6dec510bc3c7fe7a4d4"
  head "https://github.com/mattmc3/antibody.git", branch: "main"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = ["-s", "-w", "-X main.version=#{version}"]
    system "go", "build", *std_go_args(ldflags: ldflags), "./"
    generate_completions_from_executable(bin/"antibody", "completions", shells: [:zsh])
  end

  test do
    assert_match "antibody version", shell_output("#{bin}/antibody --version")
  end
end
