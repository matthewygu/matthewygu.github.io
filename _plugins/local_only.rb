# Local-only folders: listed under `local_only:` in _config.yml, they show
# up on your local preview (localhost:4000) but are left out of the live
# site, which GitHub builds with JEKYLL_ENV=production.
#
# You shouldn't need to edit this file; edit the list in _config.yml.

Jekyll::Hooks.register :site, :post_read do |site|
  next unless Jekyll.env == "production"

  folders = Array(site.config["local_only"]).map { |f| f.to_s.delete_prefix("/").chomp("/") + "/" }
  next if folders.empty?

  local = ->(item) { folders.any? { |f| item.relative_path.to_s.delete_prefix("/").start_with?(f) } }
  site.pages.reject!(&local)
  site.static_files.reject!(&local)
end
