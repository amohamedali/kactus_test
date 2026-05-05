# == Schema Information
#
# Table name: invoices
#
#  id         :integer          not null, primary key
#  name       :string
#  validated  :boolean
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

FactoryBot.define do
  factory :invoice do
    name { "MyString" }
    validated { false }

    trait :validated do
      validated { true }
    end
  end
end
