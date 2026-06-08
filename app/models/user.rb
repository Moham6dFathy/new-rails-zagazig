class User < ApplicationRecord
    has_many :created_posts, foreign_key: "creator_id", class_name: "Post"
    has_many :post_editings, foreign_key: "editor_id", class_name: "PostEditing"
    has_many :edited_posts, through: :post_editings
end
