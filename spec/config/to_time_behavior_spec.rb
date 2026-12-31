# frozen_string_literal: true

require 'rails_helper'

# Guards the Rails 7 to_time behavior kept on Rails 8.0 via
# config.active_support.to_time_preserves_timezone = :offset.
RSpec.describe 'to_time behavior' do
  let(:dst_time) { ActiveSupport::TimeZone['America/New_York'].parse('2026-07-01 12:00') }

  it 'uses the offset-only setting' do
    expect(ActiveSupport.to_time_preserves_timezone).to eq(:offset)
  end

  it 'returns a Time carrying the receiver offset without its zone name' do
    result = dst_time.to_time
    expect(result).to be_a(Time)
    expect(result.zone).to be_nil
    expect(result.utc_offset).to eq(-4 * 3600)
  end
end
