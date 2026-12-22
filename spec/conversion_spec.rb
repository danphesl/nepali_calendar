# frozen_string_literal: true

require 'spec_helper'

describe 'Converting dates' do
  let(:bs) { NepaliCalendar::BsCalendar }
  let(:ad) { NepaliCalendar::AdCalendar }

  it 'gets every day back after converting it to BS and back to AD' do
    (Date.new(1943, 4, 14)..Date.new(2034, 4, 13)).each do |date|
      nepali = bs.ad_to_bs(date.year, date.month, date.day)
      expect(ad.bs_to_ad(nepali.year, nepali.month, nepali.day).to_date).to eq(date)
      expect(nepali.wday).to eq(date.wday + 1)
    end
  end

  it 'returns nil for an AD date the table does not reach' do
    expect(bs.ad_to_bs(1943, 4, 13)).to be_nil
    expect(bs.ad_to_bs(2034, 4, 14)).to be_nil
  end

  it 'rejects a BS date that does not exist' do
    [[2083, 1, 0], [2083, 1, 32], [2083, 0, 1], [2083, 13, 1], [1999, 1, 1], [2091, 1, 1]].each do |fields|
      expect { ad.bs_to_ad(*fields) }.to raise_error(NepaliCalendar::Calendar::InvalidBSDateException, 'Invalid BS Date!')
    end
  end

  it 'raises errors a plain rescue catches' do
    expect(NepaliCalendar::Calendar::InvalidBSDateException).to be < StandardError
  end

  it 'knows the weekday of a date built from its fields' do
    expect(bs.new(nil, { year: '2083', month: 9, day: 8 }).to_s).to eq('Budhbar, 8 Poush, 2083')
  end

  it "takes today from the app's time zone" do
    allow(Time).to receive(:now).and_return(Time.utc(2026, 12, 22, 20))
    Time.use_zone('Kathmandu') { expect(bs.today.to_s).to eq('Budhbar, 8 Poush, 2083') }
  end
end
