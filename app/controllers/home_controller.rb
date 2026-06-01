class HomeController < BaseController  
  def index
    @brand = Brand.first_or_create!(name: "default brand")
    @user = User.new
  end
end
