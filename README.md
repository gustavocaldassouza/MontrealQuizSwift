# Montreal Quiz 📱

A beautiful and interactive iOS quiz app built with SwiftUI that tests your knowledge about Montreal, Canada. Learn fascinating facts about the city through engaging questions and detailed explanations.

## Features ✨

- **6 Engaging Questions**: Test your knowledge about Montreal's history, culture, geography, and landmarks
- **Beautiful UI**: Modern SwiftUI interface with smooth animations and intuitive design
- **Detailed Explanations**: Learn something new with comprehensive explanations for each answer
- **Progress Tracking**: Visual progress bar and score tracking throughout the quiz
- **Immediate Feedback**: Get instant feedback on your answers with correct/incorrect indicators
- **Performance Assessment**: Receive personalized performance messages based on your score
- **Retake Option**: Take the quiz multiple times to improve your knowledge

## Topics Covered 🏛️

The quiz covers various aspects of Montreal including:

- Official languages and bilingualism
- Geography and landmarks (Mount Royal, St. Lawrence River)
- Historic districts (Vieux-Montréal)
- Cultural institutions (Cirque du Soleil)
- Urban infrastructure (RESO underground city)

## Screenshots 📸

The app features a clean, modern interface with:

- Welcome screen with app introduction
- Question view with multiple choice options
- Feedback screen with explanations
- Completion screen with score summary

## Requirements 📋

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Installation 🚀

1. Clone the repository:

   ```bash
   git clone https://github.com/gustavocaldassouza/MontrealQuizSwift
   cd Quiz
   ```

2. Open the project in Xcode:

   ```bash
   open Quiz.xcodeproj
   ```

3. Select your target device or simulator
4. Build and run the project (⌘+R)

## Project Structure 📁

```
Quiz/
├── Quiz/
│   ├── QuizApp.swift          # Main app entry point
│   ├── ContentView.swift      # Main view with navigation logic
│   ├── QuestionView.swift     # Question display and answer selection
│   ├── FeedbackView.swift     # Answer feedback and explanations
│   ├── QuizCompletionView.swift # Final score and completion screen
│   ├── QuizModels.swift       # Data models and business logic
│   └── Assets.xcassets/       # App icons and assets
└── Quiz.xcodeproj/            # Xcode project file
```

## Architecture 🏗️

The app follows the MVVM (Model-View-ViewModel) pattern:

- **Model**: `Question` struct containing quiz data
- **View**: SwiftUI views for each screen
- **ViewModel**: `QuizViewModel` class managing app state and business logic

Key features of the architecture:

- Observable pattern for reactive UI updates
- State management through `QuizState` enum
- Separation of concerns between UI and business logic

## Customization 🎨

### Adding New Questions

To add new questions, modify the `questions` array in `QuizModels.swift`:

```swift
Question(
    text: "Your question here?",
    options: ["Option 1", "Option 2", "Option 3", "Option 4"],
    correctAnswerIndex: 0, // Index of correct answer
    explanation: "Detailed explanation of the answer"
)
```

### Styling

The app uses a consistent color scheme with blue as the primary color. You can customize colors by modifying the color values in the SwiftUI views.

## Contributing 🤝

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

## License 📄

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author 👨‍💻

Created by Gustavo Caldas de Souza

## Acknowledgments 🙏

- Montreal tourism information and historical facts
- SwiftUI documentation and community resources
- iOS development best practices

---

**Note**: This app is for educational purposes and showcases Montreal trivia. For the most up-to-date information about Montreal, please refer to official sources.
