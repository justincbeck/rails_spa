class EditFieldComponent < ApplicationComponent
  erb_template <<-ERB
    <%= form_with(model: post) do |form| %>
      <%= render FormFieldComponent.new(form: form, attribute: attribute) %>
      <%= form.button "Save" %>
    <% end %>
  ERB

  attr_reader :post, :attribute

  def initialize(post:, attribute:)
    @post = post
    @attribute = attribute
    super(:div)
  end
end
