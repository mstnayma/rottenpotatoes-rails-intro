class Movie < ActiveRecord::Base
    # Return all valid ratings
    def self.all_ratings
      %w[G PG PG-13 R NC-17]
    end
  
    # Return only movies with the given ratings, or all if none selected
    def self.with_ratings(ratings_list)
      if ratings_list.nil? || ratings_list.empty?
        all
      else
        where(rating: ratings_list)
      end
    end
  
    # Return movies filtered + sorted
    def self.sorted(ratings_list, sort_by)
      movies = with_ratings(ratings_list)
      if sort_by.present? && %w[title release_date].include?(sort_by)
        movies.order(sort_by)
      else
        movies
      end
    end
  end