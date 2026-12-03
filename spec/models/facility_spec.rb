require 'rails_helper'

RSpec.describe Facility, type: :model do

  it 'can be created with a name' do
    facility = Facility.new(name: 'Library')

    expect(facility).to be_valid
  end

end