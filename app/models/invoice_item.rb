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

class InvoiceItem < ApplicationRecord
end
