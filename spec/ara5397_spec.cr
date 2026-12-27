require "spec"
require "../src/ara5397"

describe Ara5397 do
  it "identifies itself in three languages" do
    Ara5397.summary("en").should contain("ARA 5397")
    Ara5397.summary("pt").should contain("ARA 5397")
    Ara5397.summary("es").should contain("ARA 5397")
  end

  it "has ideas in EN, PT and ES" do
    Ara5397::IDEAS.size.should eq(4)
    Ara5397::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5397.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5397::Task.new("a", true), Ara5397::Task.new("b")]
    Ara5397.tasks_done(tasks).should eq(1)
    guests = [Ara5397::Guest.new("Ana", 1, true), Ara5397::Guest.new("Bob", 2)]
    Ara5397.confirmed_count(guests).should eq(1)
    Ara5397.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5397.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5397::Moment.new("20:00", "toast"), Ara5397::Moment.new("19:00", "arrival")]
    Ara5397.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5397.search_ideas("", "en").size.should eq(4)
    Ara5397.privacy_note("en").should contain("device")
    Ara5397.privacy_note("pt").should contain("aparelho")
    Ara5397.privacy_note("es").should contain("dispositivo")
  end
end
