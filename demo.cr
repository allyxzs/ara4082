# Command-line demo for ARA 4082 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4082"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4082.summary(lang)
puts Ara4082.privacy_note(lang)
puts
puts "== Ideas =="
Ara4082::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4082.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4082.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4082.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4082::Task.new("venue", true), Ara4082::Task.new("cake")]
guests = [Ara4082::Guest.new("Ana", 1, true), Ara4082::Guest.new("Bob", 1)]
moments = [Ara4082::Moment.new("19:00", "arrival"), Ara4082::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4082.tasks_done(tasks)}/#{tasks.size} (#{Ara4082.progress(Ara4082.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4082.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4082.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4082.budget_share(195.5, guests.size)}"
puts Ara4082.retrospective(moments, lang)
puts Ara4082.welcome("Allyson", lang)
