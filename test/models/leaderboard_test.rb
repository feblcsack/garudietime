require "test_helper"

class LeaderboardTest < ActiveSupport::TestCase
  test "current finds the board built in UTC while a user ahead of UTC is on the next day" do
    travel_to Time.utc(2026, 12, 10, 18, 25) do
      board = Leaderboard.create!(
        start_date: Date.new(2026, 12, 10),
        period_type: :daily,
        finished_generating_at: Time.current
      )

      Time.use_zone("Asia/Jakarta") do
        assert_equal board, Leaderboard.current(:daily)
      end
    end
  end
end
