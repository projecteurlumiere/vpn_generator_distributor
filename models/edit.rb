# frozen_string_literal: true

class Edit < Sequel::Model(:edits)
  def self.schedule(chat_id:, message_id:, perform_at: nil, payload:)
    self.create(chat_id:, message_id:, perform_at:, payload:)
  end

  def payload=(arg)
    super JSON.dump(arg)
  end

  def payload
    JSON.parse(super, symbolize_names: true)
  end

  def perform_at=(arg)
    now = Time.now
    arg ||= now + (ENV["ENV"] == "development" ? 10 : 3600)
    raise ArgumentError unless arg.is_a? Time
    raise ArgumentError, "Delay cannot be more than 47 hours" if arg - now > 169_200 # 47 hours: tg allows 48 hours delay

    super arg
  end
end
