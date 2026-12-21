require "test_helper"

User = Struct.new(:id, :name, :email)

class HtmlSkeletonTableTest < Minitest::Spec
  it "generates a table" do
    tab = a_table

    assert tab
    assert_tag_count(tab, "table", 1)
    assert_tag_count(tab, "thead", 0)
    assert_tag_count(tab, "tr", 3)
    assert_css_class(tab, "table", "skeleton")
  end

  it "supports custom CSS classes" do
    klass = "custom"
    tab = a_table(table_class: klass)

    assert_css_class(tab, "table", klass)
  end

  it "supports custom cell blocks" do
    tab = HtmlSkeleton.new.table(%w[a bb ccc], %w[1 22]) { |row, col|
      (col == "1") ? "<bingo></bingo>" : ""
    }

    assert_tag_count(tab, "bingo", 3)

    tab = HtmlSkeleton.new.table(%w[a bb ccc], %w[1 22]) { |row, col|
      (row == "bb") ? "<bingo></bingo>" : ""
    }

    assert_tag_count(tab, "bingo", 2)
  end

  it "supports legends" do
    tab = HtmlSkeleton.new.table(
      users,
      %w[name email],
      legend: "Users"
    ) { |row, col|
      "<td>#{row.send(col)}</td>"
    }

    assert_tag_count(tab, "td", 6)
    assert_tag_count(tab, "tr", 3)
    assert_match %r{Users}, tab
    assert_match %r{bob}, tab
  end

  it "supports custom row attributes" do
    stripes = %w[odd even]

    proc = ->(_row) {
      k = stripes.shift
      stripes << k
      %(class="#{k}")
    }

    tab = HtmlSkeleton.new.table(
      users,
      %w[name email],
      tr_attribute: proc,
      legend: "Users"
    )

    assert_css_class(tab, "tr", "odd")
    assert_css_class(tab, "tr", "even")
  end

  it "does not generate legend columns for an empty legend" do
    tab = HtmlSkeleton.new.table(
      %w[a b],
      %w[x y],
      legend: ""
    )

    assert_tag_count(tab, "thead", 0)
    assert_tag_count(tab, "td", 4)
    assert_tag_count(tab, "tr", 2)
    refute_match(/class="legend"/, tab)
  end

  private

  def a_table(options = {})
    HtmlSkeleton.new.table(
      %w[a bb ccc],
      %w[1 22],
      options
    )
  end

  def users
    [
      User.new(1, "bob", "bob@sample.com"),
      User.new(2, "tom", "tom@sample.com")
    ]
  end
end
