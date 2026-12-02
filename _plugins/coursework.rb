# Coursework: turns the plain course entries in _data/coursework.yml into
# Course objects that know how to sort and describe themselves, then hands
# the templates a sorted, ready-to-render list.
#
# You shouldn't need to edit this file. Settings (department order, the
# graduate-level cutoff) live at the top of _data/coursework.yml.

module Coursework
  # One course. Everything derived from the course code lives here.
  class Course
    CODE_FORMAT = /\A([A-Z]{2,5}) (\d{4})\z/ # e.g. "CS 7150"

    attr_reader :code, :title, :term, :description, :subject, :number

    def initialize(entry, settings)
      @code        = entry["code"].to_s.strip
      @title       = entry["title"].to_s.strip
      @term        = entry["when"]
      @description = entry["description"]
      @settings    = settings

      match = CODE_FORMAT.match(@code)
      unless match
        raise ArgumentError,
              "Coursework: bad code #{@code.inspect} for #{@title.inspect}. " \
              "Use a department and 4-digit number, like \"CS 7150\"."
      end
      @subject = match[1]
      @number  = match[2].to_i
    end

    # First digit of the number: 7 for 7150, 5 for 5180...
    def level
      number / 1000
    end

    def graduate?
      number >= @settings.graduate_from
    end

    # "CS 7150: Deep Learning"
    def label
      "#{code}: #{title}"
    end

    # Highest level first; within a level, by department order; then highest
    # number first. Departments not in the list go after, A-Z.
    def sort_key
      [-level, @settings.department_rank(subject), subject, -number]
    end

    # What the templates see (as `c` in _includes/course.html).
    def to_liquid
      {
        "code"        => code,
        "title"       => title,
        "label"       => label,
        "when"        => term,
        "description" => description,
        "subject"     => subject,
        "number"      => number,
        "level"       => level,
        "graduate"    => graduate?,
      }
    end
  end

  # The settings block at the top of the data file.
  class Settings
    attr_reader :graduate_from

    def initialize(data)
      @department_order = Array(data["department_order"]).map(&:to_s)
      @graduate_from    = (data["graduate_from"] || 5000).to_i
    end

    def department_rank(subject)
      @department_order.index(subject) || @department_order.length
    end
  end

  # Runs once per build, before pages render: wraps and sorts every group.
  class Catalog < Jekyll::Generator
    safe true
    priority :high

    def generate(site)
      data = site.data["coursework"]
      return unless data

      settings = Settings.new(data)
      all = []
      Array(data["groups"]).each do |group|
        courses = Array(group["courses"]).map { |entry| Course.new(entry, settings) }
        all.concat(courses)
        group["courses"] = courses.sort_by(&:sort_key).map(&:to_liquid)
      end
      # Lets the page show the "G = Graduate-level course" key only when needed.
      data["graduate_count"] = all.count(&:graduate?)
    end
  end
end
