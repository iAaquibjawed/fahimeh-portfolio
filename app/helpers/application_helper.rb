module ApplicationHelper
  DEFAULT_PROFILE_IMAGE = "fahimeh-jafari.jpeg"

  def profile_avatar(profile, css_class: "h-full w-full object-cover")
    src = profile.photo_url.presence
    if src
      image_tag src,
        alt: "#{profile.full_name} — portrait",
        class: css_class,
        loading: "eager",
        decoding: "async",
        fetchpriority: "high",
        allow_other_host: true
    elsif asset_available?(DEFAULT_PROFILE_IMAGE)
      image_tag DEFAULT_PROFILE_IMAGE,
        alt: "#{profile.full_name} — portrait",
        class: css_class,
        loading: "eager",
        decoding: "async",
        fetchpriority: "high"
    else
      initials = profile_initials(profile)
      tag.div(
        class: "flex h-full min-h-[280px] w-full items-center justify-center bg-gradient-to-br from-accent/25 via-paper to-ink/5 font-serif text-5xl font-semibold tracking-tight text-accent md:min-h-0 md:text-6xl",
        role: "img",
        "aria-label": "Placeholder: #{profile.full_name}"
      ) do
        initials
      end
    end
  end

  def asset_available?(logical_path)
    File.exist?(Rails.root.join("app/assets/images", logical_path))
  end

  def profile_initials(profile)
    words = profile.full_name.to_s.split.reject { |w| w.match?(/\A(?:dr|prof|mr|mrs|ms)\z/i) }
    letters = words.map { |w| w[0] }.join
    letters[0, 2].to_s.upcase.presence || "FJ"
  end
end
