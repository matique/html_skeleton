require "test_helper"

class HtmlSkeletonCalendarTest < Minitest::Spec
  it "generates a calendar" do
    cal = a_calendar

    assert cal
    assert_tag_count(cal, "tr", 92)
    assert_tag_count(cal, "table", 13)
    assert_css_class(cal, "table", "skeleton")
    assert_match %r{August}, cal
  end

  it "uses the requested year as the default title" do
    cal = HtmlSkeleton.new.calendar(year: 2012)

    assert_match(/2012/, cal)
  end

  it "supports an explicit title" do
    cal = HtmlSkeleton.new.calendar(
      year: 2012,
      title: "My Calendar"
    )

    assert_match(/My Calendar/, cal)
  end

  private

  def a_calendar(options = {})
    HtmlSkeleton.new.calendar({ year: 2012 }.merge(options))
  end
end
