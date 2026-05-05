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

  validates :name, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :tva, presence: true, numericality: { greater_than: 0 }

  validate :invoice_must_not_validated
  before_destroy :validate_invoice_not_validated

  belongs_to :invoice

private

  def invoice_must_not_validated
    if invoice&.validated?
      errors.add(:base, "Unable to modify or create this item because the invoice is already validated.")
      true # Used in before destroy callback to check if we can destroy or not
    end
  end

  def validate_invoice_not_validated
    throw(:abort) if invoice_must_not_validated
  end

end
