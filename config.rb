set :relative_links, true
activate :relative_assets

helpers do
  def documents_in(category)
    sitemap.resources.select do |resource|
      source = resource.source_file.to_s
      resource.path.start_with?("#{category}/") &&
        resource.path != "#{category}/index.html" &&
        source.match?(/\.html\.(md|markdown)\z/i)
    end.sort_by { |resource| document_title(resource).downcase }
  end

  def document_title(resource)
    resource.data.title || File.basename(resource.path, ".html").tr("-_", " ").capitalize
  end
end
