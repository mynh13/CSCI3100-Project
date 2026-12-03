require 'rails_helper'

RSpec.describe LostItem, type: :model do

  let(:facility) do
    Facility.create!(name: 'Library')
  end

  let(:category) do
    Category.create!(name: 'Electronics')
  end

  it 'is invalid without a name' do
    item = LostItem.new(found_date: Date.today, facility: facility, category: category)

    expect(item).not_to be_valid
  end

  it 'is invalid without a found date' do
    item = LostItem.new(name: 'Wallet', facility: facility, category: category)

    expect(item).not_to be_valid
  end

  it 'supports available status' do
    item = LostItem.new(status: :available)

    expect(item.available?).to be true
  end

  it 'supports claim_pending status' do
    item = LostItem.new(status: :claim_pending)

    expect(item.claim_pending?).to be true
  end

  it 'supports collecting status' do
    item = LostItem.new(status: :collecting)

    expect(item.collecting?).to be true
  end

  it 'supports collected status' do
    item = LostItem.new(status: :collected)

    expect(item.collected?).to be true
  end
end
