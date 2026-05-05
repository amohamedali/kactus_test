# == Schema Information
#
# Table name: invoice_items
#
#  id         :integer          not null, primary key
#  name       :string
#  quantity   :integer
#  price      :float
#  tva        :float
#  invoice_id :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

FactoryBot.define do
  factory :invoice_item do
    name { "MyString" }
    quantity { 1 }
    price { 1.5 }
    tva { 1.5 }
    association :invoice
  end
end
