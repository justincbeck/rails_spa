class PostComponent < ApplicationComponent
  include TurboHelper
  include Turbo::FramesHelper

  erb_template <<-ERB
    <%= root_tag do %>
      <%= form_with model: post, data: { turbo_frame: turbo_frame_id(post, :title) } do %>
        <div style="position: relative;">
          <%= turbo_frame_tag turbo_frame_id(post, :title) do %>
            <%= link_to "", edit_post_path(post), style:"position: absolute; width:  100%; height: 100%" %>
            <h1><%= post.title %></h1>
          <% end %>
        </div>
      <% end %>

      <%= form_with model: post, data: { turbo_frame: turbo_frame_id(post, :body) } do %>
        <div style="position: relative;">
          <%= turbo_frame_tag turbo_frame_id(post, :body) do %>
            <%= link_to "", edit_post_path(post), style: "position: absolute; width: 100%; height: 100%" %>
            <p><%= post.body %></p>
          <% end %>
        </div>
      <% end %>
      <%= button_to "Destroy this post", post, method: :delete %>
    <% end %>
  ERB

  attr_reader :post

  def initialize(post)
    @post = post
    super(:div)
  end
end
