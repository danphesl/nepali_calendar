# frozen_string_literal: true

module NepaliCalendar
  module ViewHelpers
    # A month of BS dates, a week to a row, yielding each day. params[:start_date] picks the month, e.g. "2079-1-1".
    def bs_calendar(_options = {}, &block)
      raise ArgumentError, 'Please pass a block to bs calendar' unless block

      date = params[:start_date].present? ? BsCalendar.new(nil, %i[year month day].zip(params[:start_date].split('-')).to_h) : BsCalendar.today
      first = date.beginning_of_month.beginning_of_week
      last = date.end_of_month.end_of_week
      days = (first.to_date..last.to_date).map { |day| BsCalendar.from_date(day) }

      render 'nepali_calendar/bs_calendar', month: date, days: days, block: block
    end
  end
end
