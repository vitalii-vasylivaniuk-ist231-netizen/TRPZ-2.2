require 'faker'

puts "Очищення бази..."
Post.destroy_all
User.destroy_all

puts "Створення юзерів та постів..."

# Створюємо твого головного юзера
main_user = User.create!(
  login: "bmw_driver_99",
  name: "Віталій",
  password: "password123"
)

# Створюємо твій конкретний пост
Post.create!(
  title: "Я власник BMW M5 F90",
  description: "BMW M5 F90 це супер седан, тири-пири, 600 сил під капотом, розгін до сотні за 3.4 секунди і повний привід! Ідеальна машина на кожен день.",
  user: main_user
)

# Створюємо ще 4 фейкових юзерів з постами на автомобільну тематику
4.times do
  user = User.create!(
    login: Faker::Internet.unique.username,
    name: Faker::Name.name,
    password: Faker::Internet.password(min_length: 8)
  )

  rand(1..3).times do
    Post.create!(
      title: "Огляд на #{Faker::Vehicle.make_and_model}",
      description: Faker::Lorem.paragraph(sentence_count: 3),
      user: user
    )
  end
end

puts "Готово! Створено #{User.count} юзерів та #{Post.count} постів."