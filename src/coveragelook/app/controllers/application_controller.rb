require "clipbot"

class ApplicationController < ActionController::Base
  def index
    @clip = Clipbot.generate_clips(1).first
  end
end
