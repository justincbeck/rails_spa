require "active_support/concern"

module TurboStreamable
  extend ActiveSupport::Concern

  private

  def respond_with_turbo_stream(*actions)
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: actions
      end
    end
  end
end
