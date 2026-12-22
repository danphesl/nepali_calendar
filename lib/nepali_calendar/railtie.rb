# frozen_string_literal: true

module NepaliCalendar
  class Engine < Rails::Engine
    initializer 'nepali_calendar.view_helpers' do
      ActiveSupport.on_load(:action_view) { include NepaliCalendar::ViewHelpers }
    end
  end
end
