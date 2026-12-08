require 'yard'
require 'tomparse'
require 'yard-tomdoc/version'

module YARD

  module TomDoc
    # Distribution name of this program.
    NAME = 'yard-tomdoc'

    # Tags supported by YARD that Tomparse can handle.
    TAGS = %w{abstract attr attr_reader attr_writer attribute author deprecated note see since todo version}

    # Parse comments with TomDoc and then provide YARD with results. 
    #
    # Arguments
    #
    #   yard    - [Docstring,DocstringParser] instance of yard object
    #   comment - [String] comment string
    #
    # Returns instance of [TomDoc].
    def self.yard_parse(yard, comment)
      tomdoc = TomParse.parse(comment)

      # TODO: TomParse should make the `strip` unecessary
      tomdoc.examples.each {|ex| yard.create_tag(:example, "\n" + ex.strip) }

      # TODO: how to figure-out class of argument ?
      tomdoc.arguments.each {|arg| yard.create_tag(:param, "#{arg.name} #{arg.description}") }

      tomdoc.arguments.each do |arg|
        arg.options.each do |opt|
          yard.create_tag(:option, "#{arg.name} #{opt.name} #{opt.description}")
        end
      end

      tomdoc.raises.each {|r| yard.create_tag(:raise, r.sub(/\ARaises\s+/, '')) }

      if tomdoc.returns.empty?
        if md = /\[(.*?)\]\s*\Z/.match(tomdoc.description)
          klass = md[1]
          yard.create_tag(:return, "[#{klass}]")
        end
      end

      tomdoc.returns.each do |r|
        if md = /\AReturn(s)?\ nothing(\.)?\Z/.match(r)
          yard.create_tag(:return, "[void]")
        elsif md = /\[(.*?)\]\Z/.match(r)
          klass = md[1]
          desc  = md.pre_match
          yard.create_tag(:return, "[#{klass}] #{desc}")
        elsif md = /\[(.*?)\]/.match(r)
          klass = md[1]
          desc  = r.sub("[#{md[1]}]", md[1])
          yard.create_tag(:return, "[#{klass}] #{desc}")
        elsif md = /\AReturns\s+([A-Z].*?)\s+/.match(r)
          klass = md[1]
          desc  = md.post_match
          yard.create_tag(:return, "[#{klass}] #{desc}")
        else
          desc = r.sub(/\AReturns\s+/, '')
          yard.create_tag(:return, desc)
        end
      end

      yard.create_tag(:yield, tomdoc.yields) if tomdoc.yields

      yard.create_tag(:deprecated, 'Do not use this in new code, and replace it when updating old code.') if tomdoc.deprecated?

      yard.create_tag(:api, 'public')  if tomdoc.public?
      yard.create_tag(:api, 'private') if tomdoc.internal?

      tomdoc.tags.each do |(label, desc)|
        tag = label.to_s.downcase
        if TAGS.include?(tag)
          yard.create_tag(tag.to_sym, desc.to_s)
        end
      end

      tomdoc
    end

  end

  # Plugin parser for parsing TomDoc formatted comments.
  #
  class TomDocParser < DocstringParser

    # Parse a comment as TomDoc, creating the YARD tags it implies and
    # leaving the description as the docstring's text.
    def parse_content(content)
      tomdoc = TomDoc.yard_parse(self, content)
      text   = tomdoc.description.to_s

      # Remove trailing/leading whitespace / newlines
      @text = text.gsub(/\A[\r\n\s]+|[\r\n\s]+\Z/, '')
    end

    public :create_tag
  end

  # Set the parser as default when parsing
  YARD::Docstring.default_parser = TomDocParser
end
