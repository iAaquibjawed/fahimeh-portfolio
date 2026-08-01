class Profile < ApplicationRecord
  has_many :research_interests, -> { order(:position) }, dependent: :destroy
  has_many :fundings, -> { order(:position) }, dependent: :destroy
  has_many :teaching_modules, -> { order(:position) }, dependent: :destroy
  has_many :blog_entries, -> { order(:position, published_on: :desc) }, dependent: :destroy

  validates :slug, presence: true, uniqueness: true

  def self.primary
    find_by!(slug: "fahimeh-jafari")
  end
end
