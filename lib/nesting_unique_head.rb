# Nested unique header generation
require 'middleman-core/renderers/redcarpet'

class NestingUniqueHeadCounter < Middleman::Renderers::MiddlemanRedcarpetHTML
  def initialize
    super
    @@headers_history = {} if !defined?(@@headers_history)
  end

  # "(v2 beta)" in a heading is shown to readers, but the id leaves out
  # "beta" so links keep working once version 2 is no longer in beta.
  def header(text, header_level)
    id_text = text.sub(/\(v2 beta\)/, '(v2)')
    friendly_text = id_text.gsub(/<[^>]*>/,"").parameterize
    @@headers_history[header_level] = id_text.parameterize

    if header_level > 1
      for i in (header_level - 1).downto(1)
        friendly_text.prepend("#{@@headers_history[i]}-") if @@headers_history.key?(i)
      end
    end

    return "<h#{header_level} id='#{friendly_text}'>#{text}</h#{header_level}>"
  end
end
