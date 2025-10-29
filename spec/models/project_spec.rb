require "rails_helper"

RSpec.describe Project, type: :model do
  it "is invalid without name" do
    expect(build(:project, name: nil)).not_to be_valid
  end

  it "destroys dependent tasks" do
    project = create(:project)
    task = create(:task, :with_project, project: project)
    project.destroy
    expect(Task.exists?(task.id)).to be false
  end
end


