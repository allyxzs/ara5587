# Command-line demo for ARA 5587 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5587"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5587.summary(lang)
puts Ara5587.privacy_note(lang)
puts
puts "== Ideas =="
Ara5587::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5587.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5587.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5587.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5587::Task.new("venue", true), Ara5587::Task.new("cake")]
guests = [Ara5587::Guest.new("Ana", 1, true), Ara5587::Guest.new("Bob", 1)]
moments = [Ara5587::Moment.new("19:00", "arrival"), Ara5587::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5587.tasks_done(tasks)}/#{tasks.size} (#{Ara5587.progress(Ara5587.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5587.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5587.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5587.budget_share(195.5, guests.size)}"
puts Ara5587.retrospective(moments, lang)
puts Ara5587.welcome("Allyson", lang)
