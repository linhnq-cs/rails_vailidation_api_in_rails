# frozen_string_literal: true

class Api::HomeValidator
  def initialize(model_name, account)
    @model_name = model_name
    @account = account
  end

  def index(opts)
  end
end
