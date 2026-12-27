# Command-line demo for ARA 5354 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5354"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5354.summary(lang)
puts Ara5354.privacy_note(lang)
puts
puts "== Ideas =="
Ara5354::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5354.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5354.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5354.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5354::Task.new("venue", true), Ara5354::Task.new("cake")]
guests = [Ara5354::Guest.new("Ana", 1, true), Ara5354::Guest.new("Bob", 1)]
moments = [Ara5354::Moment.new("19:00", "arrival"), Ara5354::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5354.tasks_done(tasks)}/#{tasks.size} (#{Ara5354.progress(Ara5354.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5354.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5354.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5354.budget_share(195.5, guests.size)}"
puts Ara5354.retrospective(moments, lang)
puts Ara5354.welcome("Allyson", lang)
