class Memora < Formula
  desc "Another spaced repetition flashcard app"
  homepage "https://github.com/jpalardy/memora"
  url "https://github.com/jpalardy/memora/archive/refs/tags/3.6.0.tar.gz"
  sha256 "b2c7d78759d5753f2f183f9412b87b4b1fa8fe5854826aa053012baa13812eac"
  license "MIT"

  depends_on "elm" => :build
  depends_on "go" => :build

  def install
    cd "web" do
      system "elm", "make", "src/Main.elm", "--optimize", "--output", "public/js/app.js"
    end

    ldflags = "-X github.com/jpalardy/memora/cmd.VERSION=#{version}"
    system "go", "build", *std_go_args(ldflags:)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memora --version")
  end
end
