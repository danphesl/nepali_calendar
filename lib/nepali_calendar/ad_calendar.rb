# frozen_string_literal: true

module NepaliCalendar
  class AdCalendar < Calendar
    MONTHNAMES = Date::MONTHNAMES

    class << self
      def bs_to_ad(year, month, day) = from_date(BsCalendar.parse(year, month, day))

      def from_date(date) = new(nil, year: date.year, month: date.month, day: date.day)

      def parse(year, month, day) = from_fields(year, month, day).to_date
    end

    # These return a Date. wday is 0 for Sunday, as in Date.
    delegate :wday, :beginning_of_week, :end_of_week, :beginning_of_month, :end_of_month, to: :to_date

    def to_date
      raise InvalidADDateException unless year && month && day && Date.valid_date?(year, month, day)

      Date.new(year, month, day)
    end

    def wday_name = Date::DAYNAMES[wday]
  end
end
