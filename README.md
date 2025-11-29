# Language Learning Platform 🌍

A comprehensive language learning web application built with Ruby on Rails 8, featuring interactive exercises and gamified learning experiences.

## Features

### 🔐 Authentication
- User authentication with Devise
- Secure login/logout functionality

### 🌐 Multi-Language Support
- **Spanish** 🇪🇸
- **Arabic** 🇸🇦
- **Bahasa Indonesia** 🇮🇩
- **German** 🇩🇪

### 📚 Vocabulary Collections
Organized by categories and CEFR levels:
- **Categories**: Essential, All Words, Travelling, Food, City, Numbers, Time
- **CEFR Levels**: A1 (Nouns, Adjectives, Verbs), A2, B1, B2, C1
- **Sub-categories**: A1 All Words, A1 Nouns, A1 Adjectives, A1 Verbs, A2 All Words, B1 All Words, B2 All Words, C1 All Words

### 🎮 Interactive Exercises

#### 1. Match Exercise 🎯
- Match 5 words with their translations
- Instant visual feedback
- Score tracking per round

#### 2. Spell Exercise ✏️
- Type the correct word based on translation
- Live spell-checking feedback
- Hints with first letters and word length

#### 3. Fill Exercise 📝
- Fill in the blank words in sentences
- Context-based learning
- Translation hints available

### 📊 Progress Tracking
- Individual word statistics
- Accuracy percentage per vocabulary
- Recent practice history
- Overall performance metrics

## Technical Architecture

### SOLID Principles Implementation

#### Single Responsibility Principle (SRP)
- **Service Objects**: Each exercise type has its own service class
  - `MatchExerciseService` - handles matching logic
  - `SpellExerciseService` - handles spelling verification
  - `FillExerciseService` - handles sentence completion
- **Models**: Each model has a single, well-defined responsibility
- **Controllers**: Thin controllers delegating business logic to services

#### Open/Closed Principle (OCP)
- `BaseExerciseService` - provides common interface for all exercises
- New exercise types can be added by extending the base class without modifying existing code

#### Liskov Substitution Principle (LSP)
- All exercise services inherit from `BaseExerciseService` and can be used interchangeably
- Factory pattern ensures correct substitution

#### Interface Segregation Principle (ISP)
- Focused interfaces in service objects
- Models expose only necessary methods

#### Dependency Inversion Principle (DIP)
- Controllers depend on service abstractions, not concrete implementations
- `ExerciseFactory` creates service instances dynamically
- Services are injected with required dependencies

### Technology Stack

- **Backend**: Ruby on Rails 8.0.4
- **Database**: SQLite (development), Solid Queue, Solid Cache, Solid Cable
- **Authentication**: Devise
- **Frontend**: 
  - Stimulus.js for interactive exercises
  - Tailwind CSS for styling
  - Turbo for SPA-like navigation
- **Pagination**: Kaminari

### Project Structure

```
app/
├── controllers/          # Thin controllers following SOLID
│   ├── dashboard_controller.rb
│   ├── exercises_controller.rb
│   ├── languages_controller.rb
│   └── vocabularies_controller.rb
├── models/              # Domain models with clear responsibilities
│   ├── language.rb
│   ├── sentence.rb
│   ├── user.rb
│   ├── user_language.rb
│   ├── user_progress.rb
│   └── vocabulary.rb
├── services/            # Business logic service objects
│   └── exercises/
│       ├── base_exercise_service.rb      # Base class (OCP)
│       ├── exercise_factory.rb           # Factory pattern (DIP)
│       ├── fill_exercise_service.rb
│       ├── match_exercise_service.rb
│       └── spell_exercise_service.rb
├── javascript/
│   └── controllers/     # Stimulus controllers
│       ├── fill_exercise_controller.js
│       ├── match_exercise_controller.js
│       └── spell_exercise_controller.js
└── views/              # Responsive views with Tailwind CSS
```

## Getting Started

### Prerequisites
- Ruby 3.x
- Rails 8.0.4
- SQLite3

### Installation

1. Install dependencies:
```bash
bundle install
```

2. Setup database:
```bash
bin/rails db:migrate
bin/rails db:seed
```

3. Start the server:
```bash
bin/dev
```

4. Visit `http://localhost:3000`

### Demo Account
- **Email**: demo@example.com
- **Password**: password123

## Usage

1. **Sign Up/Login**: Create an account or use demo credentials
2. **Select Language**: Choose which language you want to learn
3. **Start Exercises**: Choose from Match, Spell, or Fill exercises
4. **Browse Vocabulary**: Explore vocabulary by category and level
5. **Track Progress**: View your learning statistics on the dashboard

## Database Schema

### Core Models
- **User**: Authentication and user data
- **Language**: Available languages (Spanish, Arabic, Bahasa, German)
- **Vocabulary**: Words with translations, categories, and levels
- **Sentence**: Complete sentences for fill exercises
- **UserLanguage**: User's selected languages
- **UserProgress**: Tracks user performance per vocabulary

## API Design

### Exercise Flow
1. User selects exercise type → `ExercisesController#new`
2. Factory creates appropriate service → `ExerciseFactory.create`
3. Service generates exercise data → `#generate`
4. User completes exercise
5. Controller validates answers → `ExercisesController#create`
6. Service checks answers → `#check_answer`
7. Progress is recorded → `UserProgress#record_attempt`

## Contributing

This project follows SOLID principles and clean code practices. When contributing:
1. Keep services focused on single responsibilities
2. Use service objects for business logic
3. Keep controllers thin
4. Write tests for new features
5. Follow Ruby style guide

## License

This project is open source and available under the MIT License.

## Future Enhancements

- [ ] Audio pronunciation
- [ ] Spaced repetition algorithm
- [ ] Multiplayer challenges
- [ ] Achievement badges
- [ ] Mobile app (React Native/Flutter)
- [ ] AI-powered conversation practice
- [ ] More languages (French, Italian, Japanese, etc.)
- [ ] Flashcard mode
- [ ] Speaking exercises with speech recognition

---

Built with ❤️ using Ruby on Rails and SOLID principles
