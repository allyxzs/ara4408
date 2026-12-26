# Command-line demo for ARA 4408 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4408"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4408.summary(lang)
puts Ara4408.privacy_note(lang)
puts
puts "== Ideas =="
Ara4408::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4408.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4408.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4408.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4408::Task.new("venue", true), Ara4408::Task.new("cake")]
guests = [Ara4408::Guest.new("Ana", 1, true), Ara4408::Guest.new("Bob", 1)]
moments = [Ara4408::Moment.new("19:00", "arrival"), Ara4408::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4408.tasks_done(tasks)}/#{tasks.size} (#{Ara4408.progress(Ara4408.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4408.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4408.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4408.budget_share(195.5, guests.size)}"
puts Ara4408.retrospective(moments, lang)
puts Ara4408.welcome("Allyson", lang)
