require "test_helper"

class HtmlSkeletonCalendarDatesTest < Minitest::Spec
  it "highlights today" do
    today = Time.respond_to?(:zone) && Time.zone ?
      Time.zone.today : Date.today

    cal = this_month_calendar

    assert_match(
      %r{class="day .*today"[^>]*>#{today.day}<},
      cal
    )
  end

  it "starts weeks on Monday by default" do
    assert_match(
      %r{<tr class="dayName">\s*<th [^>]*scope="col"><abbr title="Monday">Mo},
      a_calendar
    )
  end

  it "starts weeks on Sunday when requested" do
    cal = HtmlSkeleton.new.calendar(
      year: 2024,
      month: 9,
      first_day_of_week: 0
    )

    assert_match(
      %r{<tr class="dayName">\s*<th [^>]*>},
      cal
    )

    assert_match(
      %r{<abbr title="Sunday">Su</abbr>},
      cal
    )
  end

  private

  def a_calendar(options = {})
    HtmlSkeleton.new.calendar({ year: 2012 }.merge(options))
  end

  def this_month_calendar(options = {})
    now = Time.respond_to?(:zone) && Time.zone ?
      Time.zone.today : Date.today

    HtmlSkeleton.new.calendar(
      { year: now.year, month: now.month }.merge(options)
    )
  end
end
