# frozen_string_literal: true

require 'spec_helper'
require 'action_controller/railtie'

describe NepaliCalendar::ViewHelpers do
  def calendar(query = '')
    stub_const('CalendarController', Class.new(ActionController::Base) do
      helper NepaliCalendar::ViewHelpers
      append_view_path File.expand_path('../app/views', __dir__)
      def show = render(inline: '<%= bs_calendar { |date| "[#{date.month}/#{date.day}]" } %>')
    end)
    routes = ActionDispatch::Routing::RouteSet.new
    routes.draw { get '/calendar', to: 'calendar#show' }
    CalendarController.include(routes.url_helpers)
    routes.call(Rack::MockRequest.env_for("/calendar#{query}")).last.each.to_a.join
  end

  it 'draws whole weeks around the month asked for' do
    html = calendar('?start_date=2083-6-15')
    expect(html).to include('Ashwin, 2083', 'start_date=2083-5-27', 'start_date=2083-7-1')
    expect(html.scan(/\[\d+\/\d+\]/).values_at(0, 4, -1)).to eq(%w[[5/28] [6/1] [6/31]])
  end

  it 'draws this month when none is asked for' do
    today = NepaliCalendar::BsCalendar.today
    expect(calendar).to include("#{today.month_name}, #{today.year}")
  end
end
