# Command-line demo for ARA 4414 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4414"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4414.summary(lang)
puts Ara4414.privacy_note(lang)
puts
puts "== Ideas =="
Ara4414::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4414.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4414.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4414.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4414::Task.new("venue", true), Ara4414::Task.new("cake")]
guests = [Ara4414::Guest.new("Ana", 1, true), Ara4414::Guest.new("Bob", 1)]
moments = [Ara4414::Moment.new("19:00", "arrival"), Ara4414::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4414.tasks_done(tasks)}/#{tasks.size} (#{Ara4414.progress(Ara4414.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4414.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4414.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4414.budget_share(195.5, guests.size)}"
puts Ara4414.retrospective(moments, lang)
puts Ara4414.welcome("Allyson", lang)
