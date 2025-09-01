class FormFieldComponent < ApplicationComponent
  erb_template <<-ERB
    <div>
      <%= form.label attribute, style: "display: block" %>
      <%= form.text_area attribute %>
    </div>
  ERB

  attr_reader :form, :attribute

  ATTRIBUTES = %i[title body]

  def initialize(form:, attribute:)
    @form = form
    @attribute = attribute
    validate :attribute, ATTRIBUTES
    super(:div)
  end
end
