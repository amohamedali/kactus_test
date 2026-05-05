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

  validates :name, presence: true

  validate :invoice_must_not_be_validated, on: :update
  before_destroy :validate_invoice_not_validated

  has_many :invoice_items, dependent: :delete_all

  def validate_invoice!
    update!(validated: true)
  end

private

  def invoice_must_not_be_validated
    if validated_was
      errors.add(:base, "Unable to modify this invoice because it is already validated.")
      true # Used in before destroy callback to check if we can destroy or not
    end
  end

  def validate_invoice_not_validated
    throw(:abort) if invoice_must_not_be_validated
  end

end
