# frozen_string_literal: true

require 'spec_helper'

describe 'NepaliCalendar::MONTH_LENGTHS' do
  def first_of(year, month) = NepaliCalendar::AdCalendar.bs_to_ad(year, month, 1).to_date

  it 'has twelve months of 29 to 32 days for every year, with none skipped' do
    expect(NepaliCalendar::MONTH_LENGTHS.keys).to eq((2000..2090).to_a)
    expect(NepaliCalendar::MONTH_LENGTHS.values).to all(have_attributes(size: 12, sum: 365..366))
    expect(NepaliCalendar::MONTH_LENGTHS.values.flatten).to all(be_between(29, 32))
  end

  it 'starts each month of 2082 and 2083 on the published day' do
    expect((1..12).map { |month| first_of(2082, month).iso8601 }).to eq(
      %w[2025-04-14 2025-05-15 2025-06-15 2025-07-17 2025-08-17 2025-09-17
         2025-10-18 2025-11-17 2025-12-16 2026-01-15 2026-02-13 2026-03-15]
    )
    expect((1..12).map { |month| first_of(2083, month).iso8601 }).to eq(
      %w[2026-04-14 2026-05-15 2026-06-15 2026-07-17 2026-08-17 2026-09-17
         2026-10-18 2026-11-17 2026-12-16 2027-01-15 2027-02-13 2027-03-15]
    )
    expect(first_of(2084, 1)).to eq(Date.new(2027, 4, 14))
  end
end
