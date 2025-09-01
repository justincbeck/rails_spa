class PostComponent < ApplicationComponent
  include TurboHelper
  include Turbo::FramesHelper

  erb_template <<-ERB
    <%= root_tag do %>
      <%= turbo_frame_tag turbo_frame_id(post, :current) do %>
        <%= turbo_frame_tag turbo_frame_id(post, :title) do %>
          <%= link_to edit_post_path(post), data: { turbo_frame: turbo_frame_id(post, :title) }, style: "display:block; text-decoration:none; color:inherit;" do %>
            <h1><%= post.title %></h1>
          <% end %>
        <% end %>

        <%= turbo_frame_tag turbo_frame_id(post, :body) do %>
          <%= link_to edit_post_path(post), data: { turbo_frame: turbo_frame_id(post, :body) }, style: "display:block; text-decoration:none; color:inherit;" do %>
            <p><%= post.body %></p>
          <% end %>
        <% end %>
        <%= button_to "Destroy this post", post, method: :delete %>
      <% end %>
    <% end %>
  ERB

  attr_reader :post

  def initialize(post)
    @post = post
    super(:div)
  end
end
