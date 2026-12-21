# HtmlSkeleton

[![Gem Version](https://img.shields.io/gem/v/html_skeleton?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/html_skeleton)
[![Downloads](https://img.shields.io/gem/dt/html_skeleton?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/html_skeleton)
[![GitHub Build](https://img.shields.io/github/actions/workflow/status/matique/html_skeleton/rake.yml?logo=github)](https://github.com/matique/html_skeleton/actions/workflows/rake.yml)
[![Ruby Style Guide](https://img.shields.io/badge/code_style-standard-168AFE.svg)](https://github.com/standardrb/standard)
[![MIT License](https://img.shields.io/badge/license-MIT-168AFE.svg)](http://choosealicense.com/licenses/mit/)

HtmlSkeleton provides the frame for a calendar or a table,
so no explicit loops are required to build up the HTML structure.
Filling the skeleton is done via parameters and, in particular,
with procs (Proc.new, lambda).
See below Default Options.

## Installation

As usual:
``` ruby
# Gemfile
gem "html_skeleton"
```
and run "bundle install".

## Calendar

A simple helper for creating an HTML calendar.
The "calendar" method will be available to your view templates.

Procs may be supplied to generate
particular HTML code for a day or the year.
In the example below clicking a day triggers an action.

### Examples

``` ruby
HtmlSkeleton.new.calendar                  # calendar for current year
HtmlSkeleton.new.calendar year: 2012       # calendar for year 2012
HtmlSkeleton.new.calendar year: 2012, month: 8  # calendar for August 2012

HtmlSkeleton.new.calendar {|date|
  link = "/#{controller_name}/toggle/#{@resource.id}?date=#{date}"
  style = @resource.holidays.include?(date.to_s) ?
           'font-weight:bold; color:red' : ''
  %Q{ <a style="#{style}" href="#{link}"> #{date.day.to_s} </a>}
}
```

### Default Options

``` ruby
year               current_date.year
month              nil
title              year
rows               3
calendar_class     "skeleton"
first_day_of_week  1 (Monday)
day_names          Date::DAYNAMES
month_names        Date::MONTHNAMES
abbrev             (0..1)
cell_proc          block || ->(d) { d.day.to_s}
```

Inspired by calendar_helper:

* Jeremy Voorhis -- http://jvoorhis.com
* Geoffrey Grosenbach -- http://nubyonrails.com


## Table

A simple helper for creating an HTML table.

Table only takes care of the HTML tags and expects lambdas/strings to
be supplied by the user.

### Examples

``` ruby
rows = %w{a bb ccc}
cols = %w{1 22}
HtmlSkeleton.new.table(rows, cols) {|row, col|
  col == '1' ? '<td>bingo</td>' : '<td></td>'
}
```

``` ruby
HtmlSkeleton.new.table(@users, %w{email address},
  th_attribute: lambda { |col| col.name },
  legend: 'Users') { |row, col| "<td>#{ row.send(col) }</td>" }
```

``` ruby
stripes = %w{odd even}
proc = ->(row) { k = stripes.shift; stripes << k; %Q{class="#{k}"} }
HtmlSkeleton.new.table(@users, %w{email address},
            tr_attribute: proc,
            legend: 'Users') { |row, col|
  "<td>#{ row.send(col) }</td>"
}
```

### Default Options

``` ruby
legend         nil
col_legend     ->(x) { x.to_s }
row_legend     ->(x) { x.respond_to?(:id) ? x.id : x.to_s }
th_attribute   ->(col) {}
tr_attribute   ->(row) {}
table_class    "skeleton"
cell_proc      block || ->(row, col) { "<td>#{row} #{col}</td>"}
```

## Curious?

- github.com/cthulhu666/easy_table
- github.com/giniedp/fancygrid
- github.com/hunterae/table-for
- github.com/jgdavey/tabletastic
- github.com/lunich/table_for
- github.com/watu/table_builder
- ruby-toolbox.com/projects/tableasy

## Miscellaneous

Copyright (c) 2012-2026 Dittmar Krall (www.matiq.com),
released under the [MIT license](https://opensource.org/licenses/MIT).
