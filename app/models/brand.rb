class Brand < ApplicationRecord
  has_many :settings, dependent: :destroy
  has_and_belongs_to_many :users,
                          after_add: :attach_user,
                          after_remove: :detach_user

  validates :name, presence: true

  before_validation :normalize_name

  private

  def normalize_name
    self.name = normalize_value(name)
  end

  def normalize_value(value)
    value.to_s.downcase.gsub(/test/i, "").gsub(/\s+/, "")
  end

  def attach_user(user)
    settings.find_or_create_by!(user: user) do |setting|
      setting.key = "default"
      setting.value = "default"
    end
    sync_users_count
  end

  def detach_user(user)
    settings.where(user: user).delete_all
    sync_users_count
  end

  def sync_users_count
    update_column(:users_count, users.size)
  end
end
