# frozen_string_literal: true

# Clear existing data
puts "Clearing existing data..."
UserProgress.destroy_all
UserLanguage.destroy_all
Sentence.destroy_all
Vocabulary.destroy_all
Language.destroy_all
User.destroy_all

puts "Creating languages..."
spanish = Language.create!(name: "Spanish", code: "es")
arabic = Language.create!(name: "Arabic", code: "ar")
bahasa = Language.create!(name: "Bahasa Indonesia", code: "id")
german = Language.create!(name: "German", code: "de")

puts "Creating Spanish vocabulary..."

# Essential Spanish
essential_spanish = [
  { word: "hola", translation: "hello", category: "essential", level: "A1" },
  { word: "adiós", translation: "goodbye", category: "essential", level: "A1" },
  { word: "gracias", translation: "thank you", category: "essential", level: "A1" },
  { word: "por favor", translation: "please", category: "essential", level: "A1" },
  { word: "sí", translation: "yes", category: "essential", level: "A1" },
  { word: "no", translation: "no", category: "essential", level: "A1" },
  { word: "perdón", translation: "sorry/excuse me", category: "essential", level: "A1" },
  { word: "¿cómo estás?", translation: "how are you?", category: "essential", level: "A1" }
]

# Numbers Spanish
numbers_spanish = [
  { word: "uno", translation: "one", category: "numbers", level: "A1" },
  { word: "dos", translation: "two", category: "numbers", level: "A1" },
  { word: "tres", translation: "three", category: "numbers", level: "A1" },
  { word: "cuatro", translation: "four", category: "numbers", level: "A1" },
  { word: "cinco", translation: "five", category: "numbers", level: "A1" },
  { word: "diez", translation: "ten", category: "numbers", level: "A1" },
  { word: "veinte", translation: "twenty", category: "numbers", level: "A1" },
  { word: "cien", translation: "one hundred", category: "numbers", level: "A1" }
]

# Food Spanish
food_spanish = [
  { word: "agua", translation: "water", category: "food", level: "A1" },
  { word: "pan", translation: "bread", category: "food", level: "A1" },
  { word: "carne", translation: "meat", category: "food", level: "A1" },
  { word: "pescado", translation: "fish", category: "food", level: "A1" },
  { word: "fruta", translation: "fruit", category: "food", level: "A1" },
  { word: "verdura", translation: "vegetable", category: "food", level: "A1" },
  { word: "café", translation: "coffee", category: "food", level: "A1" },
  { word: "leche", translation: "milk", category: "food", level: "A1" }
]

# Travel Spanish
travelling_spanish = [
  { word: "aeropuerto", translation: "airport", category: "travelling", level: "A2" },
  { word: "hotel", translation: "hotel", category: "travelling", level: "A1" },
  { word: "tren", translation: "train", category: "travelling", level: "A1" },
  { word: "autobús", translation: "bus", category: "travelling", level: "A1" },
  { word: "taxi", translation: "taxi", category: "travelling", level: "A1" },
  { word: "maleta", translation: "suitcase", category: "travelling", level: "A2" },
  { word: "billete", translation: "ticket", category: "travelling", level: "A2" },
  { word: "mapa", translation: "map", category: "travelling", level: "A1" }
]

# A1 Nouns
a1_nouns_spanish = [
  { word: "casa", translation: "house", category: "a1_nouns", level: "A1" },
  { word: "familia", translation: "family", category: "a1_nouns", level: "A1" },
  { word: "amigo", translation: "friend", category: "a1_nouns", level: "A1" },
  { word: "trabajo", translation: "work/job", category: "a1_nouns", level: "A1" },
  { word: "escuela", translation: "school", category: "a1_nouns", level: "A1" },
  { word: "libro", translation: "book", category: "a1_nouns", level: "A1" },
  { word: "mesa", translation: "table", category: "a1_nouns", level: "A1" },
  { word: "silla", translation: "chair", category: "a1_nouns", level: "A1" }
]

# A1 Verbs
a1_verbs_spanish = [
  { word: "ser", translation: "to be (permanent)", category: "a1_verbs", level: "A1" },
  { word: "estar", translation: "to be (temporary)", category: "a1_verbs", level: "A1" },
  { word: "tener", translation: "to have", category: "a1_verbs", level: "A1" },
  { word: "hacer", translation: "to do/make", category: "a1_verbs", level: "A1" },
  { word: "ir", translation: "to go", category: "a1_verbs", level: "A1" },
  { word: "comer", translation: "to eat", category: "a1_verbs", level: "A1" },
  { word: "beber", translation: "to drink", category: "a1_verbs", level: "A1" },
  { word: "hablar", translation: "to speak", category: "a1_verbs", level: "A1" }
]

# A1 Adjectives
a1_adj_spanish = [
  { word: "grande", translation: "big/large", category: "a1_adjectives", level: "A1" },
  { word: "pequeño", translation: "small", category: "a1_adjectives", level: "A1" },
  { word: "bueno", translation: "good", category: "a1_adjectives", level: "A1" },
  { word: "malo", translation: "bad", category: "a1_adjectives", level: "A1" },
  { word: "bonito", translation: "beautiful/pretty", category: "a1_adjectives", level: "A1" },
  { word: "feo", translation: "ugly", category: "a1_adjectives", level: "A1" },
  { word: "nuevo", translation: "new", category: "a1_adjectives", level: "A1" },
  { word: "viejo", translation: "old", category: "a1_adjectives", level: "A1" }
]

# Create all Spanish vocabulary
all_spanish = essential_spanish + numbers_spanish + food_spanish +
              travelling_spanish + a1_nouns_spanish + a1_verbs_spanish + a1_adj_spanish

all_spanish.each do |vocab|
  spanish.vocabularies.create!(vocab)
end

# Spanish Sentences
spanish_sentences = [
  { text: "Me llamo Juan", translation: "My name is Juan", category: "essential", level: "A1" },
  { text: "¿Dónde está el baño?", translation: "Where is the bathroom?", category: "essential", level: "A1" },
  { text: "Tengo hambre", translation: "I am hungry", category: "food", level: "A1" },
  { text: "La casa es grande", translation: "The house is big", category: "a1_all_words", level: "A1" },
  { text: "Mi familia es bonita", translation: "My family is beautiful", category: "a1_nouns", level: "A1" }
]

spanish_sentences.each do |sentence|
  spanish.sentences.create!(sentence)
end

puts "Created #{spanish.vocabularies.count} Spanish vocabulary words"
puts "Created #{spanish.sentences.count} Spanish sentences"

# Create German vocabulary
puts "Creating German vocabulary..."

german_vocab = [
  { word: "hallo", translation: "hello", category: "essential", level: "A1" },
  { word: "tschüss", translation: "goodbye", category: "essential", level: "A1" },
  { word: "danke", translation: "thank you", category: "essential", level: "A1" },
  { word: "bitte", translation: "please/you're welcome", category: "essential", level: "A1" },
  { word: "ja", translation: "yes", category: "essential", level: "A1" },
  { word: "nein", translation: "no", category: "essential", level: "A1" },
  { word: "Wasser", translation: "water", category: "food", level: "A1" },
  { word: "Brot", translation: "bread", category: "food", level: "A1" },
  { word: "eins", translation: "one", category: "numbers", level: "A1" },
  { word: "zwei", translation: "two", category: "numbers", level: "A1" },
  { word: "drei", translation: "three", category: "numbers", level: "A1" },
  { word: "Haus", translation: "house", category: "a1_nouns", level: "A1" },
  { word: "Stadt", translation: "city", category: "city", level: "A1" },
  { word: "Flughafen", translation: "airport", category: "travelling", level: "A2" }
]

german_vocab.each { |v| german.vocabularies.create!(v) }
puts "Created #{german.vocabularies.count} German vocabulary words"

# Create sample user
puts "Creating sample user..."
user = User.create!(
  email: "demo@example.com",
  password: "password123",
  password_confirmation: "password123"
)

puts "✅ Seed data created successfully!"
puts "📧 Demo user: demo@example.com / password123"
puts "🌍 Languages: #{Language.count}"
puts "📚 Total vocabulary: #{Vocabulary.count}"
