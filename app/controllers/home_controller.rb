class HomeController < BaseController  
  def index
    @user = User.new
    @users = @brand.users.to_a
  end
end
