# Command-line demo for ARA 5397 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5397"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5397.summary(lang)
puts Ara5397.privacy_note(lang)
puts
puts "== Ideas =="
Ara5397::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5397.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5397.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5397.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5397::Task.new("venue", true), Ara5397::Task.new("cake")]
guests = [Ara5397::Guest.new("Ana", 1, true), Ara5397::Guest.new("Bob", 1)]
moments = [Ara5397::Moment.new("19:00", "arrival"), Ara5397::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5397.tasks_done(tasks)}/#{tasks.size} (#{Ara5397.progress(Ara5397.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5397.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5397.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5397.budget_share(195.5, guests.size)}"
puts Ara5397.retrospective(moments, lang)
puts Ara5397.welcome("Allyson", lang)
