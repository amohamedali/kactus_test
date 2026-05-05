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

require 'rails_helper'

RSpec.describe InvoiceItem, type: :model do
  let(:validated_invoice) { create(:invoice, :validated) }
  let(:open_invoice) { create(:invoice) }

  describe "validations" do
    context "on create" do
      it "blocks creating an item on a validated invoice" do
        item = build(:invoice_item, invoice: validated_invoice)
        expect(item).not_to be_valid
        expect(item.errors[:base]).to include("Unable to modify or create this item because the invoice is already validated.")
      end

      it "allows creating an item on a non validated invoice" do
        item = build(:invoice_item, invoice: open_invoice)
        expect(item).to be_valid
      end
    end

    context "on update" do
      it "blocks updating an item on a validated invoice" do
        item = create(:invoice_item, invoice: open_invoice)
        item.update_column(:invoice_id, validated_invoice.id)

        expect(item).not_to be_valid
        expect(item.errors[:base]).to include("Unable to modify or create this item because the invoice is already validated.")
      end

      it "allows updating an item on a non validated invoice" do
        item = create(:invoice_item, invoice: open_invoice)
        expect(item).to be_valid
      end
    end

    context "on destroy" do
      it "blocks destroying an item on a validated invoice" do
        item = create(:invoice_item, invoice: open_invoice)
        item.update_column(:invoice_id, validated_invoice.id)

        expect { item.destroy }.not_to change(InvoiceItem, :count)
      end

      it "allows destroying an item on a non validated invoice" do
        item = create(:invoice_item, invoice: open_invoice)
        expect { item.destroy }.to change(InvoiceItem, :count).by(-1)
      end
    end
  end
end
