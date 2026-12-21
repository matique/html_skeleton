require "test_helper"

class HtmlSkeletonCalendarValidationTest < Minitest::Spec
  it "rejects invalid first days of the week" do
    assert_raises(ArgumentError) do
      HtmlSkeleton.new.calendar(first_day_of_week: 7)
    end
  end

  it "rejects non-integer first days of the week" do
    [nil, "1", 1.5].each do |day|
      assert_raises(ArgumentError) do
        HtmlSkeleton.new.calendar(first_day_of_week: day)
      end
    end
  end

  it "rejects invalid months" do
    [0, 13, -1].each do |month|
      assert_raises(ArgumentError) do
        HtmlSkeleton.new.calendar(month: month)
      end
    end
  end

  it "rejects non-integer months" do
    assert_raises(ArgumentError) do
      HtmlSkeleton.new.calendar(month: "February")
    end
  end

  it "rejects invalid rows" do
    assert_raises(ArgumentError) do
      HtmlSkeleton.new.calendar(rows: 5)
    end
  end

  it "rejects invalid years" do
    [0, -1, "2024", nil].each do |year|
      assert_raises(ArgumentError) do
        HtmlSkeleton.new.calendar(year: year)
      end
    end
  end
end
