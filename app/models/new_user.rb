class NewUser < ApplicationRecord
  belongs_to :teacher, class_name: "NewUser", foreign_key: "teacher_id", optional: true

  has_many :students, class_name: "NewUser", foreign_key: "teacher_id", dependent: :destroy
end
