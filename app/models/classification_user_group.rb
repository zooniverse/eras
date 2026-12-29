class ClassificationUserGroup < ApplicationRecord
  self.primary_key = %i[event_time classification_id user_group_id user_id]
end
