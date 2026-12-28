# Command-line demo for ARA 5776 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5776"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5776.summary(lang)
puts Ara5776.privacy_note(lang)
puts
puts "== Ideas =="
Ara5776::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5776.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5776.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5776.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5776::Task.new("venue", true), Ara5776::Task.new("cake")]
guests = [Ara5776::Guest.new("Ana", 1, true), Ara5776::Guest.new("Bob", 1)]
moments = [Ara5776::Moment.new("19:00", "arrival"), Ara5776::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5776.tasks_done(tasks)}/#{tasks.size} (#{Ara5776.progress(Ara5776.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5776.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5776.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5776.budget_share(195.5, guests.size)}"
puts Ara5776.retrospective(moments, lang)
puts Ara5776.welcome("Allyson", lang)
