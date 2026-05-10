class Quote < ApplicationRecord
    belongs_to :company

    validates :name, presence: true
    # after_create_commit -> { broadcast_prepend_later_to 'quotes'}
    # after_update_commit -> { broadcast_replace_later_to "quotes" }
    # after_destroy_commit -> { broadcast_remove_to "quotes" }
    broadcasts_to -> (quote) { "quotes" }, inserted_by: :prepend
    scope :ordered, -> { order_by("created_at desc")}
end
