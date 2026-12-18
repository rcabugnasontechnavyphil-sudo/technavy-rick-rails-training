module PostsHelper
  def post_status_badge(post)
    if post.published?
      content_tag(:span, "Published", class: "inline-flex items-center rounded-full border border-emerald-200 bg-emerald-50 px-2.5 py-0.5 text-xs font-semibold text-emerald-700")
    else
      content_tag(:span, "Draft", class: "inline-flex items-center rounded-full border border-amber-200 bg-amber-50 px-2.5 py-0.5 text-xs font-semibold text-amber-700")
    end
  end

  def comment_count_label(post)
    pluralize(post.comments.size, "comment")
  end

  def formatted_post_date(record)
    return "" if record.created_at.nil?

    record.created_at.strftime("%b %d, %Y")
  end

  def post_filter_classes(active)
    if active
      "rounded-lg bg-slate-900 px-3.5 py-1.5 text-sm font-medium text-white shadow-xs"
    else
      "rounded-lg px-3.5 py-1.5 text-sm font-medium text-slate-600 hover:bg-slate-100"
    end
  end
end
