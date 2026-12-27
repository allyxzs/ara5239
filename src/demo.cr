# Command-line demo for ARA 5239 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5239"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5239.summary(lang)
puts Ara5239.privacy_note(lang)
puts
puts "== Ideas =="
Ara5239::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5239.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5239.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5239.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5239::Task.new("venue", true), Ara5239::Task.new("cake")]
guests = [Ara5239::Guest.new("Ana", 1, true), Ara5239::Guest.new("Bob", 1)]
moments = [Ara5239::Moment.new("19:00", "arrival"), Ara5239::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5239.tasks_done(tasks)}/#{tasks.size} (#{Ara5239.progress(Ara5239.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5239.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5239.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5239.budget_share(195.5, guests.size)}"
puts Ara5239.retrospective(moments, lang)
puts Ara5239.welcome("Allyson", lang)
