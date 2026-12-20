# HtmlSkeleton &emdash; Quick Guide

*HtmlSkeleton* is a small Ruby gem for generating HTML calendars and tables.

## Installation

~~~ruby
# Gemfile
gem "html_skeleton"
~~~

and

~~~ruby
$ bundle install
~~~

## Usage

~~~ruby
require "html_skeleton"

skeleton = HtmlSkeleton.new
~~~

## Calendar

### Yearly calendar

~~~ruby
html = skeleton.calendar
html = skeleton.calendar(year: 2026)
~~~

### Monthly calendar

~~~ruby
html = skeleton.calendar(year: 2026, month: 12)
~~~

### Customize calendar

~~~ruby
html = skeleton.calendar(
  year: 2026,
  rows: 4,
  first_day_of_week: 0,
  title: "My Calendar",
  calendar_class: "custom"
)
~~~

### Custom day content

~~~ruby
html = skeleton.calendar(year: 2026) { |date|
  date.day == 15 ? "<strong>15</strong>" : date.day.to_s
}
~~~

## Table

### Basic table

~~~ruby
rows = %w[Apple Banana Orange]
cols = %w[Price Quantity]

html = skeleton.table(rows, cols)
~~~

### Custom cells

~~~ruby
html = skeleton.table(rows, cols) { |row, col|
  "<td>#{row} - #{col}</td>"
}
~~~

### Table with legends

~~~ruby
html = skeleton.table(
  rows,
  cols,
  legend: "Products",
  table_class: "products"
) { |row, col|
  "<td>#{row} - #{col}</td>"
}
~~~

## Customization Options

### Calendar

~~~ruby
year              current_date.year
month             nil
title             year
rows              3
calendar_class    "skeleton"
first_day_of_week 1 (Monday)
abbrev            0..1
cell_proc         Day number
~~~

### Table

~~~ruby
legend            nil
col_legend        ->(x) { x.to_s }
row_legend        ID or to_s
th_attribute      ->(_col) {}
tr_attribute      ->(_row) {}
table_class       "skeleton"
cell_proc         Default cell
~~~

## Notes

- Calendar weeks start on Monday by default.
- Calendar cells automatically highlight today and weekends.
- Custom blocks return HTML strings.
- Invalid calendar options raise ArgumentError.
- HtmlSkeleton does not automatically escape HTML content.
- Escape untrusted input before inserting it into generated HTML.
