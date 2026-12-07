require "minitest/autorun"
require "fileutils"
require "open3"
require "tmpdir"

class SiteTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)

  def test_build_discovers_markdown_documents_and_links_every_category
    Dir.mktmpdir("tech-radar-test") do |dir|
      assert File.exist?(File.join(ROOT, "config.rb")), "Middleman site is not configured"
      FileUtils.cp(File.join(ROOT, "config.rb"), dir)
      FileUtils.cp_r(File.join(ROOT, "source"), dir)
      FileUtils.cp_r(File.join(ROOT, "data"), dir)
      File.write(File.join(dir, "source", "ai", "sample.html.md"), <<~MARKDOWN)
        ---
        title: A sample AI document
        ---
        # A sample AI document

        A **Markdown** example.
      MARKDOWN

      output, status = Open3.capture2e(
        { "BUNDLE_GEMFILE" => File.join(ROOT, "Gemfile") },
        "bundle", "exec", "middleman", "build", chdir: dir
      )
      assert status.success?, "Middleman build failed:\n#{output}"

      home = File.read(File.join(dir, "build", "index.html"))
      {
        "ai" => "AI",
        "cloud" => "Cloud",
        "security" => "Security",
        "data" => "Data",
        "emerging-technologies" => "Emerging Technologies"
      }.each do |slug, name|
        assert_includes home, name
        assert_match(%r{href=["'][^"']*#{slug}/}, home)
        category = File.read(File.join(dir, "build", slug, "index.html"))
        assert_includes category, name
      end

      ai = File.read(File.join(dir, "build", "ai", "index.html"))
      assert_includes ai, "A sample AI document"
      assert_match(%r{href=["'][^"']*ai/sample\.html["']}, ai)
      refute_match(%r{href=["'][^"']*ai/index\.html["']}, ai)

      document = File.read(File.join(dir, "build", "ai", "sample.html"))
      assert_includes document, "<strong>Markdown</strong>"
      assert_includes document, "Emerging Technologies"
    end
  end
end
