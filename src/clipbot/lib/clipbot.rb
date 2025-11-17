# ------------------------------------------
# Top-level Clipbot module/namespace.
#
# The main entry point for code that depends on the gem.
# It's also a good place to expose configuration options!
# ------------------------------------------
module Clipbot
  autoload :Clip, "clipbot/clip" # Could also use Zeitwerk here for autoloading/reloading

  class << self
    def generate_clips(num = 3)
      (0..num).map do
        <<~CLIP
          ------------------------------
          #{Clip.generate_title}
          ------------------------------

          #{Clip.generate_content}
        CLIP
      end
    end

    def config
      # Expose config options here...
    end
  end
end
