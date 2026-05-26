# frozen_string_literal: true

sample_tasks = [
  "Buy groceries",
  "Reply to emails",
  "Walk the dog",
  "Prepare team meeting notes",
  "Pay utility bills",
  "Schedule dentist appointment",
  "Review open pull requests",
  "Plan weekend errands",
  "Update project documentation",
  "Call to confirm appointment"
]

if Rails.env.development?
  Task.destroy_all

  sample_tasks.each do |description|
    Task.create!(description: description)
  end

  puts "Seeded #{Task.count} tasks."
end
