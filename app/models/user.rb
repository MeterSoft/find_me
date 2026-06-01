class User < ApplicationRecord
  has_many :settings, dependent: :destroy
  has_and_belongs_to_many :brands

  validates :first_name, :last_name, :email, presence: true
  validates :email, uniqueness: { case_sensitive: false }

  before_validation :normalize_fields

  private

  def normalize_fields
    self.first_name = normalize_value(first_name)
    self.last_name = normalize_value(last_name)
    self.email = normalize_value(email)
  end

  def normalize_value(value)
    value.to_s.downcase.gsub(/test/i, "").gsub(/\s+/, "")
  end
end