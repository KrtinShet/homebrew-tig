class Tig < Formula
  desc "Work-first version control substrate for humans and AI coding agents"
  homepage "https://github.com/KrtinShet/tig"
  url "https://github.com/KrtinShet/tig/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "994eaa48d6b9e0c57ed71156624bca2687587b24ffcded31cfdededbb5aac0f4"
  license "MIT"
  head "https://github.com/KrtinShet/tig.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "work-first", shell_output("#{bin}/tig --help")
    system bin/"tig", "init", "--name", "brew-test"
    assert_predicate testpath/".tig", :exist?
  end
end
