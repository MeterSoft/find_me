class Setting < ApplicationRecord
  belongs_to :brand
  belongs_to :user

  validates :key, :value, presence: true
  validates :user_id, uniqueness: { scope: :brand_id }
end