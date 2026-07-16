# frozen_string_literal: true

RSpec.describe Outboxd do
  it "has a version number" do
    expect(Outboxd::VERSION).not_to be_nil
  end
end
