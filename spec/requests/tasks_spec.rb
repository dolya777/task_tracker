require "rails_helper"

RSpec.describe "Tasks", type: :request do
  describe "POST /tasks/:id/complete" do
    it "marks as completed and deletes task, then redirects" do
      task = create(:task, completed: false)
      post complete_task_path(task)
      expect(response).to redirect_to(tasks_path)
      expect(Task.exists?(task.id)).to be false
    end
  end
end


