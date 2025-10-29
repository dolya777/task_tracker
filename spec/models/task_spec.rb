require "rails_helper"

RSpec.describe Task, type: :model do
  it "is valid with title" do
    expect(build(:task, title: "X")).to be_valid
  end

  it "is invalid without title" do
    expect(build(:task, title: nil)).not_to be_valid
  end

  it "deletes itself when marked completed" do
    task = create(:task, completed: false)
    task.update!(completed: true)
    expect(Task.find_by(id: task.id)).to be_nil
  end

  it "deletes project after last task is removed" do
    project = create(:project)
    t1 = create(:task, :with_project, project: project)
    t2 = create(:task, :with_project, project: project)

    t1.destroy
    expect(Project.exists?(project.id)).to be true

    t2.destroy
    expect(Project.exists?(project.id)).to be false
  end
end


