require 'rails_helper'

RSpec.describe Task, type: :model do
  describe '#status' do
    it 'is pending by default' do
      my_task = Task.create!(title: Faker::Lorem.sentence, description: Faker::Lorem.paragraph)
      expect(my_task.title).to eq Task.last.title
      expect(my_task.pending?).to be true
      expect(my_task.done?).to be false
    end
  end
end
