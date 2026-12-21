require 'nokogiri'

def toc_data(page_content)
  html_doc = Nokogiri::HTML::DocumentFragment.parse(page_content)

  # get a flat list of headers
  headers = []
  html_doc.css('h1, h2, h3').each do |header|
    headers.push({
      id: header.attribute('id').to_s,
      content: header.children,
      title: header.children.to_s.gsub(/<[^>]*>/, ''),
      level: header.name[1].to_i,
      children: []
    })
  end

  [3,2].each do |header_level|
    header_to_nest = nil
    headers = headers.reject do |header|
      if header[:level] == header_level
        header_to_nest[:children].push header if header_to_nest
        true
      else
        header_to_nest = header if header[:level] < header_level
        false
      end
    end
  end
  headers
end

TOC_LABEL_TEXT = {
  'beta' => 'v2 beta',
  'legacy' => 'Legacy',
  'deprecated' => 'Deprecated'
}.freeze

# The text of a menu entry, with its labels.
# A heading that ends in "(v2 beta)" shows a "v2 beta" label in place of that
# text. Other labels come from the page's toc_labels list, keyed by heading id.
def toc_entry(header, toc_labels)
  text = header[:content].to_s
  kinds = []
  beta_suffix = /\s*\(v2 beta\)\s*\z/
  if text =~ beta_suffix
    text = text.sub(beta_suffix, '')
    kinds << 'beta'
  end
  (toc_labels || {}).each do |kind, ids|
    kinds << kind.to_s if Array(ids).include?(header[:id])
  end
  kinds.uniq.each do |kind|
    text += " <span class=\"toc-label toc-#{kind}\">#{TOC_LABEL_TEXT.fetch(kind, kind)}</span>"
  end
  text
end
