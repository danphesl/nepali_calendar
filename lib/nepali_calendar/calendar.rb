# frozen_string_literal: true

module NepaliCalendar
  # A date as a year, month and day. BsCalendar and AdCalendar say which calendar it is in.
  class Calendar
    class Error < ArgumentError; end

    class InvalidADDateException < Error
      def initialize(message = 'Invalid AD Date!') = super
    end

    class InvalidBSDateException < Error
      def initialize(message = 'Invalid BS Date!') = super
    end

    class NilDateFieldsException < Error
      def initialize(message = "Date fields can't be empty!") = super
    end

    attr_reader :year, :month, :day

    # Takes "04" as well as 4. The first argument is unused; callers pass nil.
    def initialize(_view_context = nil, options = {})
      @year, @month, @day = options.values_at(:year, :month, :day).map { |field| field&.to_i }
    end

    def self.today = from_date(Date.current)

    def self.from_fields(year, month, day)
      new(nil, year: year, month: month, day: day).tap do |date|
        raise NilDateFieldsException unless [date.year, date.month, date.day].any? { |field| field&.positive? }
      end
    end
    private_class_method :from_fields

    def month_name = self.class::MONTHNAMES[month]

    # "Sombar, 21 Magh, 2072"
    def to_s = "#{wday_name}, #{day} #{month_name}, #{year}"
    alias inspect to_s
  end
end
