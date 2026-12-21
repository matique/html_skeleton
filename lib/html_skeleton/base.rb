require "date"

class HtmlSkeleton
  attr_reader :options

  def calendar(options = {}, &)
    set_calendar_options(options, &)
    month = @options[:month]
    frame = month ? "div" : "table"
    body = month ? a_month(@options[:year], month) : a_year(@options[:year])
    %(<#{frame} class="#{@options[:calendar_class]}"> #{body} </#{frame}>)
  end

  def table(rows, cols, options = {}, &)
    set_table_options(options, &)
    <<~TABLE
      <table class="#{@options[:table_class]}">
        #{table_header(cols)}
        <tbody>
          #{table_body(rows, cols)}
        </tbody>
      </table>
    TABLE
  end

  protected

  def set_calendar_options(options, &block)
    year = current_date.year
    @options = {
      year: year,
      title: year,
      rows: 3,
      calendar_class: "skeleton",
      month_names: Date::MONTHNAMES.dup,
      abbrev: (0..1),
      cell_proc: block || ->(d) { d.day.to_s },
      first_day_of_week: 1
    }.merge options

    @options[:title] = @options[:year] unless options.key?(:title)
    validate_calendar_options!

    names = (options[:day_names] || Date::DAYNAMES).dup
    unless names.is_a?(Array) && names.size == 7
      raise ArgumentError, "day_names must contain seven names"
    end

    @options[:first_day_of_week].times { names.push(names.shift) }

    @day_header = names.collect { |day|
      abbr = day[@options[:abbrev]]
      str = (abbr == day) ? day : %(<abbr title="#{day}">#{abbr}</abbr>)
      %(<th scope="col">#{str}</th>)
    }.join
  end

  def set_table_options(options, &block)
    @options = {
      legend: nil,
      col_legend: ->(x) { x.to_s },
      row_legend: ->(x) { x.respond_to?(:id) ? x.id : x.to_s },
      th_attribute: ->(_col) {},
      tr_attribute: ->(_row) {},
      table_class: "skeleton",
      cell_proc: block || ->(row, col) { "<td>#{row} #{col}</td>" }
    }.merge(options)

    legend = @options[:legend]

    unless legend.nil? || legend.is_a?(String)
      raise ArgumentError, "legend must be a String or nil"
    end

    keys = %i[col_legend row_legend th_attribute tr_attribute cell_proc]
    keys.each do |key|
      unless @options[key].respond_to?(:call)
        raise ArgumentError, "#{key} must respond to call"
      end
    end
  end

  def current_date
    (Time.respond_to?(:zone) && Time.zone) ? Time.zone.today : Date.today
  end

  private

  def validate_calendar_options!
    rows = @options[:rows]
    first_day = @options[:first_day_of_week]

    unless rows.is_a?(Integer) && rows.positive? && (12 % rows).zero?
      raise ArgumentError, "rows must be a positive divisor of 12"
    end

    unless first_day.is_a?(Integer) && (0..6).cover?(first_day)
      raise ArgumentError, "first_day_of_week must be between 0 and 6"
    end

    month = @options[:month]
    if month && (!month.is_a?(Integer) || !(1..12).cover?(month))
      raise ArgumentError, "month must be an integer between 1 and 12"
    end

    year = @options[:year]
    unless year.is_a?(Integer) && year.positive?
      raise ArgumentError, "year must be a positive integer"
    end

    unless @options[:cell_proc].respond_to?(:call)
      raise ArgumentError, "cell_proc must respond to call"
    end
  end
end
