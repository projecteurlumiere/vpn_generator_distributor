# frozen_string_literal: true
class FakeBot
  attr_reader :calls, :api

  def initialize
    @api = self
    @calls = []
  end

  def method_missing(method, *args, **kwargs)
    @calls << { method: method, args: args, kwargs: kwargs }
    nil
  end
end
