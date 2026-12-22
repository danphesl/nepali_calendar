# frozen_string_literal: true

module NepaliCalendar
  # Shrawan to Ashad, named by the last two digits of its BS years: 7879 is Shrawan 2078 to Ashad 2079.
  class FiscalYear
    attr_reader :start_year, :end_year

    class << self
      # (2079, 2, 12) => 7879
      def fiscal_year_for_bs_date(year, month, day) = containing(BsCalendar.new(nil, year: year, month: month, day: day))

      def fiscal_year_in_bs_for_ad_date(date) = containing(BsCalendar.ad_to_bs(date.year, date.month, date.day))

      def current_fiscal_year = containing(BsCalendar.today)

      private

      def containing(bs_date)
        start_year = bs_date.month < 4 ? bs_date.year - 1 : bs_date.year
        new(*[start_year, start_year + 1].map { |year| year.to_s.last(2) })
      end
    end

    def initialize(start_year, end_year)
      @start_year = start_year
      @end_year = end_year
    end

    # Both in BS
    def beginning_of_year = BsCalendar.new(nil, year: "20#{start_year}", month: 4, day: 1)
    def end_of_year = BsCalendar.new(nil, year: "20#{end_year}", month: 3, day: 1).end_of_month

    def to_s = "#{start_year}#{end_year}"
  end
end
