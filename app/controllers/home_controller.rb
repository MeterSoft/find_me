class HomeController < BaseController  
  def index
    @user = User.new
  end
end
