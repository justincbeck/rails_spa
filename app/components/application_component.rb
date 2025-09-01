class ApplicationComponent < ViewComponent::Base
  attr_reader :root_tag_name, :root_attrs_base

  erb_template <<-ERB
    <%= root_tag do %>
      <% content %>
    <% end %>
  ERB

  def initialize(root_tag_name = nil, root_attrs_base = {})
    @root_tag_name = root_tag_name
    with_attrs root_attrs_base
    super()
  end

  def root_attrs
    root_attrs_base.merge({ data: { component: underscored_name } })
  end

  def with_attrs(*attrs)
    @root_attrs_base = (@root_attrs_base || {}).merge(*attrs)
    self
  end

  def underscored_name
    to_s.underscore.delete_suffix("_component")
  end

  def root_tag(&block)
    return block.call unless root_tag_name

    tag.public_send root_tag_name, **root_attrs, &block
  end

  def validate(attr, arr)
    value = public_send attr
    return if value.in?(arr)

    raise "Value `#{value}` for attr `#{attr}` not in `#{arr}`"
  end
end
