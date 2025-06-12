class TasksController < ApplicationController

    before_action :task_params, only: [:create, :update]
    before_action :get_object, only: [:show, :finish_it, :update, :destroy]

    def index
        tasks = Task.all
        render json: tasks, status: :ok
    end

    def show
        render json: @task, status: :ok
    end

    def create
        task = Task.new(task_params)
        if task.save
            render json: task, status: :created
        else
            render json: task.errors.messages, status: :unprocessable_entity
        end
    end

    def finish_it
        @task.done!
        render json: @task, status: :ok
    end

    def update
        if @task.update(task_params)
            render json: @task, status: :ok
        else
            render json: { errors: @task.errors.full_mensages}, status: :bad_request
        end
    end

    def destroy
        task_title = @task.title
        @task.delete
        render json: {
            'status': 'Task deleted',
            'title': task_title
        }, status: :ok
        
    end

    private
    def get_object
        @task = Task.find(params[:id])
        rescue ActiveRecord::RecordNotFound
            render json: { error: 'Task not found' }, status: :not_found
    end

    def task_params
        params.require(:task).permit(:title, :description, :status)
    end
end
