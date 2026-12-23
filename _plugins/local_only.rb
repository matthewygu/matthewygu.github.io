# Local-only content: shows up on your local preview (localhost:4000) but is
# left out of the live site, which GitHub builds with JEKYLL_ENV=production.
#
#   local_only:        folders or single files, e.g. projects/example or work.md
#   local_navigation:  extra nav links, added after `navigation:` on your
#                      local preview only (same name/link format)
#
# You shouldn't need to edit this file; edit the lists in _config.yml.

Jekyll::Hooks.register :site, :after_init do |site|
  next if Jekyll.env == "production"

  extra = Array(site.config["local_navigation"])
  next if extra.empty?

  nav = Array(site.config["navigation"])
  links = nav.map { |item| item["link"] }
  site.config["navigation"] = nav + extra.reject { |item| links.include?(item["link"]) }
end

Jekyll::Hooks.register :site, :post_read do |site|
  next unless Jekyll.env == "production"

  paths = Array(site.config["local_only"]).map { |f| f.to_s.delete_prefix("/").chomp("/") }
  next if paths.empty?

  local = lambda do |item|
    path = item.relative_path.to_s.delete_prefix("/")
    paths.any? { |p| path == p || path.start_with?(p + "/") }
  end
  site.pages.reject!(&local)
  site.static_files.reject!(&local)
end
