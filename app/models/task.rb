class Task < ApplicationRecord
  belongs_to :project, optional: true

  has_one_attached :attachment

  validates :title, presence: true, length: { maximum: 255 }

  after_update_commit :destroy_if_completed
  after_destroy_commit :destroy_empty_project

  private

  def destroy_if_completed
    return unless saved_change_to_completed? && completed?
    destroy
  end

  def destroy_empty_project
    return unless project_id.present?
    return if project.nil? || project.destroyed?
    project.destroy unless project.tasks.exists?
  end
end


