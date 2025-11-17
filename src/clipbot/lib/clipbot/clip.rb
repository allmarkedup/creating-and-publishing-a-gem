require "faker"

module Clipbot
  module Clip
    class << self
      def generate_title
        "A review of #{Faker::Book.title} by #{Faker::FunnyName.three_word_name}"
      end

      def generate_content
        Faker::Lorem.paragraphs(number: 4).join("\n\n")
      end
    end
  end
end
