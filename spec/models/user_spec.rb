# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  describe "normalization" do
    it "removes spaces, strips test, and lowercases the fields" do
      user = described_class.create!(
        first_name: " TeSt Jane ",
        last_name: " TeSt Doe ",
        email: " TeSt Jane.Doe @Example.COM "
      )

      expect(user.first_name).to eq("jane")
      expect(user.last_name).to eq("doe")
      expect(user.email).to eq("jane.doe@example.com")
    end
  end
end