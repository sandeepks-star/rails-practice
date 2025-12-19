class User < ApplicationRecord
  has_many :flowers, foreign_key: 'person_id'

  validates :accept_terms_and_conditions, acceptance: {message: "Please confirm agreement"}
  validates :password, confirmation:true, presence:true, length:{minimum:06, maximum:10}
  validates :age, numericality: {only_integer:true}
  validates :email, uniqueness:true
  validates :age, presence:true, if: :is_registered?

  #callbacks
  before_validation:email_downcase

  after_validation:log_validation_error

  before_save:capitalize_name

  before_create:running_before_create

  after_create:running_after_create

  private
    def is_registered?
      status == 'registered'
    end

    def email_downcase
      self.email = email.downcase if email.present?
      puts "Email has been downcased"
    end

    def log_validation_error
      if errors.any?
        Rails.logger.info("validation failed for age #{age}")
      else
        Rails.logger.info("validation successfull for age #{age}")
      end
    end

    def capitalize_name
      self.name = name.capitalize
      puts "before save callback has run"
    end

    def running_before_create
      puts "Running before create"
    end

    def running_before_create
      puts "Running after create"
    end

end
