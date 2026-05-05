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

require 'rails_helper'

RSpec.describe Invoice, type: :model do
  describe "validations" do
    context "on create" do
      it "allows creating an already validated invoice" do
        invoice = build(:invoice, :validated)
        expect(invoice).to be_valid
      end
    end

    context "on update" do
      it "blocks updating a validated invoice" do
        invoice = create(:invoice, :validated)
        invoice.name = "machin"
        expect(invoice).not_to be_valid
        expect(invoice.errors[:base]).to include("Unable to modify this invoice because it is already validated.")
      end

      it "allows validating an invoice" do
        invoice = create(:invoice)
        invoice.validated = true
        expect(invoice).to be_valid
      end

      it "allows updating a non validated invoice" do
        invoice = create(:invoice)
        invoice.name = "machin"
        expect(invoice).to be_valid
      end
    end

    context "on destroy" do
      it "blocks destroying a validated invoice" do
        invoice = create(:invoice, :validated)
        expect { invoice.destroy }.not_to change(Invoice, :count)
      end

      it "allows destroying a non validated invoice" do
        invoice = create(:invoice)
        expect { invoice.destroy }.to change(Invoice, :count).by(-1)
      end
    end
  end
end
