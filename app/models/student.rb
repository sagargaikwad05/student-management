class Student < ApplicationRecord
 validates :name, presence: true
   
   around_create :log_creation
  after_create :send_welcome_email
  before_save :save_message
  after_save :save_done
  before_update :update_message
  after_update :update_done
  after_rollback :rollback_done
  before_destroy :destroy_message
  after_destroy :destroy_done






  def log_creation
    Rails.logger.info("creating student with name")
    yield
    Rails.logger.info("User created with email: ")
  end

  def send_welcome_email
    Rails.logger.info("welcome user ")
 end
  
   def save_message
    Rails.logger.info("here created before save methos")
   end

   def save_done
    Rails.logger.info(" here we created after save method")
   end
   
   def update_message
    Rails.logger.info("here display the before update method")
   end

   def update_done
    Rails.logger.info(" here display the after update method")
   end

   def rollback_done
    Rails.logger.info("here we perform rollback...!")
   end
    
   def destroy_message
    Rails.logger.info("here we perform before_destroy method")
   end

   def destroy_done
    Rails.logger.info("here we perform after_destroy  method")
   end

end

