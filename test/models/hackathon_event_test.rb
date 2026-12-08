require "test_helper"

class HackathonEventTest < ActiveSupport::TestCase
  test "is absent until both times are set and in order" do
    with_env("EVENT_STARTS_AT" => nil, "EVENT_ENDS_AT" => nil) { assert_nil HackathonEvent.current }
    with_env("EVENT_STARTS_AT" => "2027-07-17T09:00:00", "EVENT_ENDS_AT" => nil) { assert_nil HackathonEvent.current }
    with_env("EVENT_STARTS_AT" => "2027-07-18T09:00:00", "EVENT_ENDS_AT" => "2027-07-17T09:00:00") { assert_nil HackathonEvent.current }
    with_env("EVENT_STARTS_AT" => "next friday", "EVENT_ENDS_AT" => "2027-07-17T09:00:00") { assert_nil HackathonEvent.current }
  end

  test "reads times without an offset as Jakarta time" do
    with_env("EVENT_STARTS_AT" => "2027-07-17T09:00:00", "EVENT_ENDS_AT" => "2027-07-18T09:00:00+07:00", "EVENT_NAME" => nil) do
      event = HackathonEvent.current

      assert_equal "Garuda Hacks", event.name
      assert_equal Time.utc(2027, 7, 17, 2), event.starts_at
      assert_equal 24.hours, event.ends_at - event.starts_at
    end
  end

  test "the hackathon range only counts heartbeats inside the event" do
    user = User.create!(timezone: "UTC")
    [ Time.utc(2027, 7, 16, 12), Time.utc(2027, 7, 17, 12), Time.utc(2027, 7, 17, 12, 1) ].each do |time|
      user.heartbeats.create!(time: time.to_f, entity: "app.rb", type: "file", category: "coding", source_type: :direct_entry)
    end

    with_env("EVENT_STARTS_AT" => "2027-07-17T00:00:00+00:00", "EVENT_ENDS_AT" => "2027-07-18T00:00:00+00:00") do
      assert_equal 2, user.heartbeats.filter_by_time_range("hackathon").count
    end
    with_env("EVENT_STARTS_AT" => nil, "EVENT_ENDS_AT" => nil) do
      assert_equal 0, user.heartbeats.filter_by_time_range("hackathon").count
    end
  end
end
