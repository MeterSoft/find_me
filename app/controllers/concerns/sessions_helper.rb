module SessionsHelper
  extend ActiveSupport::Concern

  included do
    before_action :load_brand
  end

  protected

  def load_brand
    @brand = Brand.first_or_create!(name: "default brand")
  end
end
