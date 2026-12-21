require "test_helper"

class HtmlSkeletonCalendarMonthTest < Minitest::Spec
  it "generates a monthly calendar" do
    cal = a_month_calendar

    assert cal
    assert_tag_count(cal, "div", 1)
    assert_tag_count(cal, "table", 1)
    assert_tag_count(cal, "tr", 7)
    assert_css_class(cal, "div", "skeleton")
    assert_css_class(cal, "table", "month")
  end

  it "handles leap years" do
    cal = HtmlSkeleton.new.calendar(year: 2024, month: 2)

    assert_equal 29, day_count(cal)
  end

  it "handles non-leap years" do
    cal = HtmlSkeleton.new.calendar(year: 2023, month: 2)

    assert_equal 28, day_count(cal)
  end

  it "handles December" do
    cal = HtmlSkeleton.new.calendar(year: 2024, month: 12)

    assert_match(/December/, cal)
    assert_equal 31, day_count(cal)
  end

  it "handles January" do
    cal = HtmlSkeleton.new.calendar(year: 2025, month: 1)

    assert_match(/January/, cal)
    assert_equal 31, day_count(cal)
  end

  it "does not generate an unnecessary empty week" do
    cal = HtmlSkeleton.new.calendar(year: 2023, month: 4)

    assert_tag_count(cal, "tr", 7)
  end

  private

  def a_month_calendar(options = {})
    HtmlSkeleton.new.calendar(
      { year: 2012, month: 8 }.merge(options)
    )
  end

  def day_count(cal)
    cal.scan(/<td class="day(?: weekendDay)?(?: today)?">/).length
  end
end
