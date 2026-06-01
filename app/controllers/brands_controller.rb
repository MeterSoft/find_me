class BrandsController < BaseController
  skip_before_action :load_brand
  before_action :set_brand

  def update
    if @brand.update(brand_params)
      head :ok
    else
      render plain: @brand.errors.full_messages.to_sentence, status: :unprocessable_entity
    end
  end

  private

  def set_brand
    @brand = Brand.find(params[:id])
  end

  def brand_params
    params.require(:brand).permit(:name)
  end
end