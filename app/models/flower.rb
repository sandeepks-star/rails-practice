class Flower < ApplicationRecord
  belongs_to :user, foreign_key: 'person_id'

  validates :flower_type, inclusion: {in: %w(bouque single bunch)}

end
