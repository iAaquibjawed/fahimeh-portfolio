class HomeController < ApplicationController
  def index
    @profile = Profile.primary
  end
end
