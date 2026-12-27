# Command-line demo for ARA 5467 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5467"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5467.summary(lang)
puts Ara5467.privacy_note(lang)
puts
puts "== Ideas =="
Ara5467::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5467.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5467.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5467.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5467::Task.new("venue", true), Ara5467::Task.new("cake")]
guests = [Ara5467::Guest.new("Ana", 1, true), Ara5467::Guest.new("Bob", 1)]
moments = [Ara5467::Moment.new("19:00", "arrival"), Ara5467::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5467.tasks_done(tasks)}/#{tasks.size} (#{Ara5467.progress(Ara5467.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5467.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5467.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5467.budget_share(195.5, guests.size)}"
puts Ara5467.retrospective(moments, lang)
puts Ara5467.welcome("Allyson", lang)
