class NewPostFormComponent < ApplicationComponent
  include TurboHelper
  include Turbo::FramesHelper

  erb_template <<-ERB
    <%= turbo_frame_tag id="new_post" do %>
      <%= root_tag do %>
        <%= form_with(model: post) do |form| %>
          <% if post.errors.any? %>
            <div style="color: red">
              <h2><%= pluralize(post.errors.count, "error") %> prohibited this post from being saved:</h2>

              <ul>
                <% post.errors.each do |error| %>
                  <li><%= error.full_message %></li>
                <% end %>
              </ul>
            </div>
          <% end %>

          <div>
            <%= form.label :title, style: "display: block" %>
            <%= form.textarea :title %>
          </div>

          <div>
            <%= form.label :body, style: "display: block" %>
            <%= form.textarea :body %>
          </div>

          <div>
            <%= form.submit %>
          </div>
        <% end %>
      <% end %>
    <% end %>
  ERB

  attr_reader :post

  def initialize
    @post = Post.new
    super(:div)
  end
end
