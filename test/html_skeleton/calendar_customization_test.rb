require "test_helper"

class HtmlSkeletonCalendarCustomizationTest < Minitest::Spec
  it "supports custom CSS classes" do
    klass = "custom"
    cal = a_calendar(calendar_class: klass)

    assert_css_class(cal, "table", klass)
  end

  it "supports abbreviated day names" do
    cal = a_calendar

    assert_match %r{>Mo<}, cal
    refute_match %r{>Monday<}, cal
    assert_match %r{>Monday<}, a_calendar(abbrev: 0..5)
  end

  it "supports custom cell blocks" do
    cal = HtmlSkeleton.new.calendar(year: 2012) { |date|
      (date.day == 15) ? "<bingo></bingo>" : date.day.to_s
    }

    assert_tag_count(cal, "bingo", 12)
  end

  it "does not modify supplied day names" do
    names = Date::DAYNAMES.dup
    original = names.dup

    HtmlSkeleton.new.calendar(
      year: 2012,
      day_names: names,
      first_day_of_week: 1
    )

    assert_equal original, names
  end

  private

  def a_calendar(options = {})
    HtmlSkeleton.new.calendar({ year: 2012 }.merge(options))
  end
end
