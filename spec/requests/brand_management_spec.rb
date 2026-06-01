# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Brand management", type: :request do
  before do
    host! "lvh.me"
  end

  describe "GET /" do
    it "creates a default brand when none exists" do
      expect {
        get root_path
      }.to change(Brand, :count).by(1)

      expect(response).to have_http_status(:ok)
      expect(Brand.last.name).to eq("defaultbrand")
    end
  end

  describe "PATCH /brands/:id" do
    it "autosaves the normalized brand name" do
      brand = create(:brand, name: "Original")

      patch brand_path(brand), params: { brand: { name: " TeSt New Brand " } }

      expect(response).to have_http_status(:ok)
      expect(brand.reload.name).to eq("newbrand")
    end
  end

  describe "POST /brands/:brand_id/users" do
    it "creates a brand user, normalizes attributes, and creates a setting" do
      brand = create(:brand)

      expect {
        post brand_users_path(brand), params: {
          user: {
            first_name: " TeSt Jane ",
            last_name: " TeSt Doe ",
            email: " TeSt Jane.Doe @Example.COM "
          }
        }
      }.to change(User, :count).by(1)
        .and change(Setting, :count).by(1)

      expect(response).to redirect_to(root_path)

      user = User.last
      expect(user.first_name).to eq("jane")
      expect(user.last_name).to eq("doe")
      expect(user.email).to eq("jane.doe@example.com")
      expect(brand.reload.users_count).to eq(1)
      expect(brand.users).to include(user)
    end
  end

  describe "DELETE /brands/:brand_id/users/:id" do
    it "removes the user from the brand and deletes the brand-user setting" do
      brand = create(:brand)
      user = create(:user)
      brand.users << user

      expect {
        delete brand_user_path(brand, user)
      }.to change { brand.reload.users_count }.from(1).to(0)
        .and change { brand.settings.where(user: user).count }.from(1).to(0)

      expect(response).to redirect_to(root_path)
      expect(brand.users.reload).not_to include(user)
    end
  end
end