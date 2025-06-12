require 'rails_helper'


RSpec.describe "Tasks", type: :request do
  def content(response)
    JSON.parse(response.body)
  end

  describe "GET /tasks" do
    let!(:tasks) { create_list(:task, 5) }

    it 'return all items' do
      get '/tasks'

      expect(response).to have_http_status(:ok)
      expect(content(response).size).to eq 5
    end
  end

  describe 'GET /tasks/<:id>' do
    let!(:task) { create(:task) }

    it 'return item' do
      get "/tasks/#{task.id}"
      
      expect(response).to have_http_status(:ok)
      expect(content(response)['id']).to eq(task.id)
      expect(content(response)['title']).to eq(task.title)
      expect(content(response)['status']).to eq(task.status)
    end
  end

  describe 'POST /tasks' do
    it 'return a new task' do
      task = {
        title: Faker::Lorem.sentence,
        description: Faker::Lorem.paragraph,
      }
      post '/tasks', params: {task: task}

      expect(response).to have_http_status(:created)
      expect(content(response)['title']).to eq task[:title]
    end

    it 'return error if missing title' do
      task = {
        description: Faker::Lorem.paragraph
      }
      post '/tasks', params: {task: task}

      expect(response).to have_http_status(:unprocessable_entity)
      expect(content(response)).to have_key('title')
      expect(content(response)['title']).to include(I18n.t('errors.messages.blank'))
    end

    it 'return error if missing description' do
      task = {
        title: Faker::Lorem.sentence
      }
      post '/tasks', params: {task: task}

      expect(response).to have_http_status(:unprocessable_entity)
      expect(content(response)).to have_key('description')
      expect(content(response)['description']).to include(I18n.t('errors.messages.blank'))
    end
  end

  describe "PUT /tasks/<:id>/finish" do
    let!(:task) { create(:task) }
    
    it 'change status from pending to done' do
      expect(task.status).to eq('pending')

      put "/tasks/#{task.id}/finish"

      expect(response).to have_http_status(:ok)
      expect(Task.last.status).to eq('done')
    end

    it 'return error if not founded' do

      put "/tasks/#{task.id + 100}/finish"

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH /tasks/<:id>/" do
    let!(:task) { create(:task) }
    
    it 'change status from pending to done' do

      task_change = {
        title: 'Lorem'
      }

      patch "/tasks/#{task.id}/", params: {task: task_change}

      expect(response).to have_http_status(:ok)
      expect(Task.last.title).to eq(task_change[:title])
      expect(content(response)['title']).to eq(task_change[:title])
    end
  end

  describe "DELETE /tasks/<:id>" do
    let!(:task) { create(:task) }

    it "return the title if done" do
      delete "/tasks/#{task.id}"

      expect(response).to have_http_status(:ok)
      expect(content(response)['title']).to eq(task.title)
    end

    it "return error if not found" do
      delete "/tasks/#{task.id + 100}"

      expect(response).to have_http_status(:not_found)
    end
  end
end
