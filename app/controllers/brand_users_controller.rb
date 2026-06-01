class BrandUsersController < BaseController
  skip_before_action :load_brand
  before_action :set_brand

  def create
    user = User.find_or_initialize_by(email: normalized_email)
    user.assign_attributes(user_params)

    if user.save
      @brand.users << user unless @brand.users.exists?(user.id)
      redirect_to root_path
    else
      redirect_to root_path, alert: user.errors.full_messages.to_sentence
    end
  end

  def destroy
    user = @brand.users.find(params[:id])
    @brand.users.destroy(user)
    redirect_to root_path
  end

  private

  def set_brand
    @brand = Brand.find(params[:brand_id])
  end

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email)
  end

  def normalized_email
    user_params[:email].to_s.downcase.gsub(/test/i, "").gsub(/\s+/, "")
  end
end