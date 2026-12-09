require_relative 'lib/yard-tomdoc/version'

Gem::Specification.new do |s|
  s.name        = 'yard-tomdoc'
  s.version     = YARD::TomDoc::VERSION
  s.summary     = 'TomDoc for YARD'
  s.description = 'Use TomDoc documentation format with YARD.'

  s.authors  = ['Trans', 'Loren Segal']
  s.email    = ['transfire@gmail.com']
  s.homepage = 'https://github.com/rubyworks/yard-tomdoc'
  s.license  = 'MIT'

  s.metadata = {
    'source_code_uri'   => 'https://github.com/rubyworks/yard-tomdoc',
    'bug_tracker_uri'   => 'https://github.com/rubyworks/yard-tomdoc/issues',
    'changelog_uri'     => 'https://github.com/rubyworks/yard-tomdoc/blob/master/HISTORY.md',
    'documentation_uri' => 'https://rubydoc.info/gems/yard-tomdoc'
  }

  s.required_ruby_version = '>= 3.1'

  s.files         = Dir['lib/**/*.rb', 'README.md', 'HISTORY.md', 'LICENSE.txt']
  s.require_paths = ['lib']

  s.add_dependency 'yard', '>= 0.9'
  s.add_dependency 'tomparse', '>= 0.4.0'

  s.add_development_dependency 'rake', '>= 13'
  s.add_development_dependency 'rubytest', '>= 0.11.1'
  s.add_development_dependency 'spectrum', '>= 0.2'
  s.add_development_dependency 'ae', '>= 1.9'
end
