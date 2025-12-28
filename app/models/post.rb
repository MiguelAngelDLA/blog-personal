class Post < ApplicationRecord
    extend FriendlyId
    friendly_id :title, use: :slugged

    has_rich_text :content

    enum :status, { draft: 0, published: 1 }
    
    validates :title, presence: true
end
