# Tufte-style post rendering. Posts are written exactly as before; this plugin
#  - takes the punchline line (*–...*) at the top of a post as its subtitle,
#    dropping any closing period (the punchline never has one)
#  - drops the old hashtag line (<p class="post-tags">)
#  - labels each post with one stream (data / history / review / essay)
#  - picks the first image as the link-preview picture
#  - turns footnotes into margin notes, figure captions into margin captions,
#    wraps tables, and turns <small> credit lines into quiet end notes.

module TufteSite
  STREAMS = [
    [%w[data elections], "data"],
    [%w[history], "history"],
    [%w[bookreview], "review"],
  ].freeze

  def self.stream(topics)
    t = Array(topics).map(&:to_s)
    STREAMS.each { |keys, name| return name if (keys & t).any? }
    "essay"
  end

  def self.prepare(doc)
    body = doc.content
    body = body.sub(/\A\s*\*(–[^*\n]+)\*[ \t]*\n/) do
      doc.data["dek"] = Regexp.last_match(1).strip.sub(/\.\z/, "")
      ""
    end
    body = body.gsub(%r{^<p class="post-tags">.*?</p>[ \t]*\n}, "")
    doc.content = body
    doc.data["stream"] ||= stream(doc.data["topics"])
    doc.data["og_image"] ||= body[%r{(/images/blog/[^"')\s]+\.(?:jpe?g|png))}, 1]
  end

  def self.transform(html)
    # footnotes -> sidenotes
    notes = {}
    html = html.gsub(%r{<div class="footnotes"[^>]*>.*?</div>}m) do |blk|
      blk.scan(%r{<li id="fn:([^"]+)"[^>]*>\s*<p>(.*?)(?:\s|&nbsp;| )*<a href="#fnref:[^"]+"[^>]*>.*?</a>\s*</p>\s*</li>}m) do |id, txt|
        notes[id] = txt
      end
      ""
    end
    html = html.gsub(%r{<sup id="fnref:([^"]+)"[^>]*>.*?</sup>}m) do
      id = Regexp.last_match(1)
      next Regexp.last_match(0) unless notes[id]
      sid = "sn-#{id.gsub(/[^\w-]/, '-')}"
      %(<label for="#{sid}" class="margin-toggle sidenote-number"></label><input type="checkbox" id="#{sid}" class="margin-toggle"><span class="sidenote">#{notes[id]}</span>)
    end

    # figures: caption to the margin; photo grids keep captions under each photo
    in_grid = false
    html = html.gsub(%r{<div class="photo-grid">|</div>|<figure[^>]*>.*?</figure>}m) do |m|
      if m == %(<div class="photo-grid">)
        in_grid = true
        m
      elsif m == "</div>"
        in_grid = false
        m
      elsif in_grid
        m.sub(/<figure[^>]*>/, "<figure>")
      else
        cap = m[%r{<figcaption>(.*?)</figcaption>}m, 1]
        inner = m.sub(/<figure[^>]*>/, "").sub(%r{</figure>\z}, "").sub(%r{\s*<figcaption>.*?</figcaption>}m, "")
        note = cap ? %(<span class="marginnote">#{cap.strip}</span>) : ""
        %(<figure class="text">#{note}#{inner.strip}</figure>)
      end
    end

    html = html.gsub("<table>", %(<div class="table-wrap"><table>)).gsub("</table>", "</table></div>")
    html.gsub(%r{<p><small>(.*?)</small></p>|<small>(.*?)</small>}m) do
      %(<p class="endnote">#{Regexp.last_match(1) || Regexp.last_match(2)}</p>)
    end
  end
end

Jekyll::Hooks.register :site, :pre_render do |site|
  site.posts.docs.each { |doc| TufteSite.prepare(doc) }
end

Jekyll::Hooks.register :posts, :post_convert do |doc|
  doc.content = TufteSite.transform(doc.content)
end
