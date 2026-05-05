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

class Invoice < ApplicationRecord
end
