require "date"

# calendar methods ###################################################
class HtmlSkeleton
  attr_reader :day_header

  protected

  def a_year(year)
    rows = @options[:rows]
    cols = 12 / rows

    body = (0..rows - 1).collect { |y|
      str = (1..cols).collect { |x| "<td>#{a_month(year, y * cols + x)}</td>" }
      "<tr>#{str.join}</tr>"
    }
    <<~THEAD
      <thead>
        <tr>
          <th colspan="#{cols}">#{@options[:title]}</th>
        </tr>
      </thead>

      <tbody>
        #{body.join}
      </tbody>
    THEAD
  end

  def a_month(year, month)
    title = @options[:month_names][month]
    <<~TABLE
      <table class="month">
        <thead>
          <tr class="monthName">
            <th colspan="7">#{title}</th>
          </tr>
          <tr class="dayName">#{@day_header}</tr>
        </thead>
        <tbody>
          #{days_of_month(year, month)}
        </tbody>
      </table>
    TABLE
  end

  def days_of_month(year, month)
    first_weekday = @options[:first_day_of_week]
    cell_proc = @options[:cell_proc]
    today = current_date

    first = Date.civil(year, month, 1)
    last = Date.civil(year, month, -1)

    offset = (first.wday - first_weekday) % 7
    remaining = (first_weekday - (last + 1).wday) % 7

    cal = +"<tr>"
    cal << "<td></td>" * offset

    first.upto(last) do |date|
      cal << a_day(date, today, cell_proc)

      if (date.wday - first_weekday) % 7 == 6 && date != last
        cal << "</tr><tr>"
      end
    end

    cal << "<td></td>" * remaining
    cal << "</tr>"
  end

  def a_day(date, today, block)
    attrs = "day"
    attrs += " weekendDay" if weekend?(date)
    attrs += " today" if date == today
    "<td class=\"#{attrs}\">#{block.call(date)}</td>"
  end

  def weekend?(date)
    [0, 6].include?(date.wday)
  end
end
