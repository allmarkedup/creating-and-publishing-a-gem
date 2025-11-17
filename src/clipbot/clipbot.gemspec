# ------------------------------------------
# This `.gemspec` file is executed as a Ruby file.
#
# You can use whatever Ruby you like to make a specifications 'dynamic'
# but it's generally a good idea to keep spec files simple and clear.
# # ------------------------------------------

# Files can be required using relative paths...
require_relative "lib/clipbot/version"

# ...or the `lib` directory path can be prepended onto the global $LOAD_PATH
# stack so that files can then be `required` in the usual fashion.
#
# lib = File.expand_path("../lib", __FILE__)
# $LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
# require "clipbot/version"

# ------------------------------------------
# Main gem specification block
#
# Yields a spec config object for setting attributes on.
# ------------------------------------------
Gem::Specification.new do |spec|

  # ------------------------------------------
  # Required attributes
  #
  # https://guides.rubygems.org/specification-reference/#required-gemspec-attributes
  # ------------------------------------------

  spec.name        = "clipbot"
  spec.version     = Clipbot::VERSION

  spec.summary     = "PR coverage generator tool"
  spec.author      = "Mark Perkins"

  spec.files       = ["lib/clipbot.rb", "lib/clipbot"] # Specify files and directories to include

  # ------------------------------------------
  # Required attributes
  #
  # https://guides.rubygems.org/specification-reference/#recommended-gemspec-attributes
  # ------------------------------------------

  spec.license     = "MIT"

  spec.email       = "mark@allmarkedup.com"
  spec.description = "This isn't a real thing. It's just an example for a talk about creating & publishing gems :)"

  spec.homepage    = "https://rubygems.org/gems/clipbot"
  spec.metadata    = {
    "homepage_uri"      => spec.homepage,
    "documentation_uri" => "#{spec.homepage}/docs",
    "bug_tracker_uri"   => "https://github.com/clipbot/issues",
  }

  spec.required_ruby_version = "~> 3.2"

  # ------------------------------------------
  # Optional attributes (well, some of them...)
  #
  # https://guides.rubygems.org/specification-reference/#optional-gemspec-attributes
  # ------------------------------------------

  # Another way to add directories into the $LOAD_PATH.
  # This doesn't affect `require` statements in this file however!
  spec.require_paths = ["lib"]

  # Runtime dependencies of this gem should be specified here -
  # NOT in the Gemfile (if there is one).
  spec.add_dependency "faker", "~> 3.5"

  # Development dependencies of this gem can _either_ be specified here
  # _or_ in an accompanying Gemfile in the root of the project.
  spec.add_development_dependency "minitest", "~> 5.0"

  # Specify any executables
  spec.executables = "generate" # Run using `bin/generate`
end
