# Nepali Calendar
This repo is a fork of https://github.com/lalusaud/nepali_calendar/. Since the original repo wasn't being actively maintained, we took the liberty to add/fix functionalities

[![Build Status](https://travis-ci.org/lalusaud/nepali_calendar.svg)](https://travis-ci.org/lalusaud/nepali_calendar)
[![Gem Version](https://badge.fury.io/rb/nepali_calendar.svg)](http://badge.fury.io/rb/nepali_calendar)
[![Code Climate](https://codeclimate.com/github/lalusaud/nepali_calendar/badges/gpa.svg)](https://codeclimate.com/github/lalusaud/nepali_calendar)
[![Test Coverage](https://codeclimate.com/github/lalusaud/nepali_calendar/badges/coverage.svg)](https://codeclimate.com/github/lalusaud/nepali_calendar/coverage)

A Ruby gem for generating Nepali Calendar (Bikram Sambat Calendar). You can also convert dates between BS and AD. Nepali Calendar is based on the API from [codeartsnepal](http://sourceforge.net/projects/nepalidateconve/).

## Installation
Add this line to your application's Gemfile:

```ruby
gem 'nepali_calendar', git: 'https://github.com/danphesl/nepali_calendar.git', branch: 'master'
```

And then execute:

    $ bundle


## Usage

#### AD to BS
```ruby
date = NepaliCalendar::BsCalendar.ad_to_bs(2026, 12, 23)
date.to_s         # => "Budhbar, 8 Poush, 2083"
date.year         # => 2083
date.month        # => 9
date.day          # => 8
date.end_of_month # => Bihibar, 30 Poush, 2083
date.to_date      # => the same day as a Ruby Date
```
It returns `nil` for a date outside BS 2000 to 2090.

#### BS to AD
```ruby
NepaliCalendar::AdCalendar.bs_to_ad(2083, 9, 8).to_date # => Wed, 23 Dec 2026
```
A date that does not exist raises `NepaliCalendar::Calendar::InvalidBSDateException`.

To build a BS date from its parts:
```ruby
NepaliCalendar::BsCalendar.new(nil, { year: 2083, month: 9, day: 8 })
```

#### Fiscal year
```ruby
year = NepaliCalendar::FiscalYear.current_fiscal_year
year.to_s              # => "8384"
year.beginning_of_year # => 1 Shrawan, in BS
year.end_of_year       # => the last day of Ashad, in BS

NepaliCalendar::FiscalYear.fiscal_year_for_bs_date(2083, 9, 8)
NepaliCalendar::FiscalYear.fiscal_year_in_bs_for_ad_date(Date.new(2026, 12, 23))
```

#### A month in a view
```erb
<%= bs_calendar do |date| %>
  <%= date.day %>
<% end %>
```

## Updating the calendar
Month lengths are in `lib/nepali_calendar/month_lengths.rb`. No formula gives them: the Nepal Panchanga Nirnayak Samiti publishes each year's calendar before the year starts. When a new one is out, check that year's row against it and add its month starts to `spec/month_lengths_spec.rb`.

## Contributing
1. Fork it ( https://github.com/Daanphe/nepali_calendar.git )
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Test in console with `irb -r nepali_calendar -I ./lib`
4. Commit your changes (`git commit -am 'Add some feature'`)
5. Push to the branch (`git push origin my-new-feature`)
6. Create a new Pull Request
