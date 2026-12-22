# frozen_string_literal: true

module NepaliCalendar
  class BsCalendar < Calendar
    MONTHNAMES = %w[nil Baisakh Jestha Ashad Shrawn Bhadra Ashwin Kartik Mangshir Poush Magh Falgun Chaitra].freeze
    DAYNAMES = %w[nil Aitabar Sombar Mangalbar Budhbar Bihibar Sukrabar Sanibar].freeze

    FIRST_YEAR = MONTH_LENGTHS.keys.first
    FIRST_DAY = Date.new(1943, 4, 14) # 1 Baisakh 2000

    # The Julian day each month starts on, with the day after the last month at the end.
    # Finding a date is then one search, and finding a day is one lookup.
    MONTH_STARTS = MONTH_LENGTHS.values.flatten.each_with_object([FIRST_DAY.jd]) do |length, starts|
      starts << starts.last + length
    end.freeze

    class << self
      # nil when the date is outside the years in MONTH_LENGTHS
      def ad_to_bs(year, month, day) = from_date(AdCalendar.parse(year, month, day))

      def from_date(date)
        return unless date.jd.between?(MONTH_STARTS.first, MONTH_STARTS.last - 1)

        index = MONTH_STARTS.bsearch_index { |start| start > date.jd } - 1
        year, month = index.divmod(12)
        new(nil, year: FIRST_YEAR + year, month: month + 1, day: date.jd - MONTH_STARTS[index] + 1)
      end

      def parse(year, month, day) = from_fields(year, month, day).to_date
    end

    def to_date
      raise InvalidBSDateException unless day&.between?(1, days_in_month)

      Date.jd(MONTH_STARTS[month_index] + day - 1)
    end

    # 1 is Aitabar (Sunday), 7 is Sanibar (Saturday)
    def wday = to_date.wday + 1
    def wday_name = DAYNAMES[wday]

    def +(days) = self.class.from_date(to_date + days)
    def -(days) = self + -days

    def beginning_of_week = self - (wday - 1)
    def end_of_week = self + (7 - wday)
    def beginning_of_month = self.class.new(nil, year: year, month: month, day: 1)
    def end_of_month = self.class.new(nil, year: year, month: month, day: days_in_month)

    # "2072-10-21"
    def to_param = [year, month, day].join('-')

    private

    def days_in_month
      raise InvalidBSDateException unless MONTH_LENGTHS.key?(year) && month&.between?(1, 12)

      MONTH_LENGTHS[year][month - 1]
    end

    def month_index = (year - FIRST_YEAR) * 12 + month - 1
  end
end
