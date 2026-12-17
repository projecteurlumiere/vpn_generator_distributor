# frozen_string_literal: true

class Delete < Sequel::Model(:deletes)
  def self.schedule(chat_id:, message_id:, perform_at: nil)
    self.create(chat_id:, message_id:, perform_at:)
  end

  def perform_at=(arg)
    now = Time.now
    arg ||= now + (ENV["ENV"] == "development" ? 10 : 3600)
    raise ArgumentError unless arg.is_a? Time
    raise ArgumentError, "Delay cannot be more than 47 hours" if arg - now > 169_200 # 47 hours: tg allows 48 hours delay

    super arg
  end
end
