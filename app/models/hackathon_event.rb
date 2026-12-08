# The hackathon being tracked, configured with EVENT_NAME, EVENT_STARTS_AT and
# EVENT_ENDS_AT. Times without a UTC offset are read as Jakarta time.
class HackathonEvent
  TIMEZONE = "Asia/Jakarta"
  DEFAULT_NAME = "Garuda Hacks"

  attr_reader :name, :starts_at, :ends_at

  def self.current
    starts_at = parse(ENV["EVENT_STARTS_AT"])
    ends_at = parse(ENV["EVENT_ENDS_AT"])
    return unless starts_at && ends_at && ends_at > starts_at

    new(name: ENV["EVENT_NAME"].presence || DEFAULT_NAME, starts_at:, ends_at:)
  end

  def self.parse(value)
    ActiveSupport::TimeZone[TIMEZONE].iso8601(value) if value.present?
  rescue ArgumentError
    Rails.logger.warn("Ignoring invalid hackathon time: #{value.inspect}")
    nil
  end
  private_class_method :parse

  def initialize(name:, starts_at:, ends_at:)
    @name = name
    @starts_at = starts_at
    @ends_at = ends_at
  end

  def range = starts_at..ends_at

  def as_props
    { name:, starts_at: starts_at.iso8601, ends_at: ends_at.iso8601 }
  end
end
