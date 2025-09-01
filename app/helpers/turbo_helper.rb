module TurboHelper
  def turbo_frame_id(record, type, context = nil)
    id = dom_id(record, type)
    id += "_#{context}" if context
    id
  end
end
