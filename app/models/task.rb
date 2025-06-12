class Task < ApplicationRecord
    enum :status, {pending: 0, done: 1}

    validates :title, presence: true
    validates :description, presence: true
end
