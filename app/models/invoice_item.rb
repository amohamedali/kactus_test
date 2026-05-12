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

  after_save :broadcast_total
  after_destroy :broadcast_total

  def total
    price * quantity
  end

  # TVA is represented as a fraction in database
  # so for 20% tva we store 0.20
  # total with tax becomes total * 1.20
  def total_with_tax
    total * (1 + tva)
  end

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

  def broadcast_total
    ActionCable.server.broadcast("invoice_total_#{invoice_id}", invoice.totals)
  end

end
