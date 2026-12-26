# Command-line demo for ARA 4317 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4317"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4317.summary(lang)
puts Ara4317.privacy_note(lang)
puts
puts "== Ideas =="
Ara4317::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4317.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4317.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4317.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4317::Task.new("venue", true), Ara4317::Task.new("cake")]
guests = [Ara4317::Guest.new("Ana", 1, true), Ara4317::Guest.new("Bob", 1)]
moments = [Ara4317::Moment.new("19:00", "arrival"), Ara4317::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4317.tasks_done(tasks)}/#{tasks.size} (#{Ara4317.progress(Ara4317.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4317.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4317.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4317.budget_share(195.5, guests.size)}"
puts Ara4317.retrospective(moments, lang)
puts Ara4317.welcome("Allyson", lang)
