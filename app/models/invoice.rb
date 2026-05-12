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

  ## Invoice total calculations
  # methods use object attributes to avoid doing multiple queries if we call it on the same object
  # if you want to force the query during the lifecycle of the object,
  # you can either reload the object from db or reset those attributes to nil
  def total
    @total ||= invoice_items.sum("price * quantity")
  end

  def total_tax
    @total_tax ||= invoice_items.sum("price * quantity * tva")
  end

  def total_with_tax
    @total_with_tax ||= invoice_items.sum("price * quantity * (1 + tva)")
  end

  # This method is a simpler way to call all three previous method in one SQL query
  def totals
    @result ||= invoice_items.pick(
      Arel.sql("SUM(price * quantity)"),
      Arel.sql("SUM(price * quantity * tva)")
    ).map { |v| v || 0 }

    total = @result[0]
    total_tax = @result[1]

    { total: total, total_tax: total_tax, total_with_tax: total + total_tax }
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
