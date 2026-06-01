# frozen_string_literal: true

require "rails_helper"

RSpec.describe Brand, type: :model do
  subject(:brand) { build(:brand) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
  end

  describe "normalization" do
    it "removes spaces, strips test, and lowercases the name" do
      brand = create(:brand, name: " TeSt Acme Brand ")

      expect(brand.name).to eq("acmebrand")
    end
  end

  describe "brand users" do
    let(:brand) { create(:brand) }
    let(:user) { create(:user) }

    it "creates one setting and updates users_count when a user is added" do
      expect {
        brand.users << user
      }.to change { brand.reload.users_count }.from(0).to(1)

      expect(brand.settings.where(user: user).count).to eq(1)
    end

    it "removes the setting and decrements users_count when a user is removed" do
      brand.users << user

      expect {
        brand.users.destroy(user)
      }.to change { brand.reload.users_count }.from(1).to(0)

      expect(brand.settings.where(user: user)).to be_empty
    end
  end
end
