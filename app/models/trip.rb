class Trip < ApplicationRecord
  URL_REGEX = URI::DEFAULT_PARSER.make_regexp(%w[http https])

  validates :name,
            presence: true,
            uniqueness: { case_sensitive: false }

  validates :image_url,
            presence: true,
            format: { with: URL_REGEX }

  validates :short_description, :long_description, presence: true

  validates :rating,
            presence: true,
            numericality: { only_integer: true },
            inclusion: { in: 1..5 }

  scope :search, ->(term) {
    return all if term.blank?

    where("name ILIKE ?", "%#{sanitize_sql_like(term)}%")
  }

  scope :min_rating, ->(rating) {
    return all if rating.blank?

    where("rating >= ?", rating.to_i)
  }

  scope :sorted, ->(sort) {
    direction = %w[asc desc].include?(sort) ? sort : "asc"

    order(rating: direction)
  }

  def self.filter(params)
    search(params[:search])
      .min_rating(params[:min_rating])
      .sorted(params[:sort])
  end
end
