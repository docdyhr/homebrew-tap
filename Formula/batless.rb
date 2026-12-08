class Batless < Formula
  desc "Fast, non-blocking code and text viewer inspired by bat"
  homepage "https://github.com/docdyhr/batless"
  version "0.7.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/docdyhr/batless/releases/download/v0.7.4/batless-aarch64-apple-darwin.tar.gz"
      sha256 "2c43fcc1ab18e201e860dd117c24232794e2f1dcdfd1009a4435fffab3114782"
    else
      url "https://github.com/docdyhr/batless/releases/download/v0.7.4/batless-x86_64-apple-darwin.tar.gz"
      sha256 "24e64154e00314844ae827718fe8d6947a86689a463f27d6739871de5d468818"
    end
  end

  on_linux do
    url "https://github.com/docdyhr/batless/releases/download/v0.7.4/batless-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c4a9823b59405f158626e3e294fed264edde9c12d6460c26a91e88dc69e88257"
  end

  def install
    bin.install "batless"
  end

  test do
    (testpath/"test.rs").write <<~EOS
      fn main() {
          println!("Hello, batless!");
      }
    EOS

    assert_match version.to_s, shell_output("#{bin}/batless --version")
    assert_match "batless", shell_output("#{bin}/batless --help")
    assert_match "Hello, batless!", shell_output("#{bin}/batless #{testpath}/test.rs")

    json_output = shell_output("#{bin}/batless --mode=json #{testpath}/test.rs")
    assert_match(/"mode":\s*"json"/, json_output)
    assert_match(/"language":\s*"Rust"/, json_output)

    index_output = shell_output("#{bin}/batless --mode=index #{testpath}/test.rs")
    assert_match "main", index_output
  end
end
