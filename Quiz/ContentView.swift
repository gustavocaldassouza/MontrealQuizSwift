//
//  ContentView.swift
//  Quiz
//
//  Created by Gustavo Caldas de Souza on 2025-10-02.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = QuizViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Main content based on quiz state
                switch viewModel.quizState {
                case .notStarted:
                    WelcomeView(viewModel: viewModel)
                case .inProgress:
                    QuestionView(viewModel: viewModel)
                case .showingFeedback:
                    FeedbackView(viewModel: viewModel)
                case .completed:
                    QuizCompletionView(viewModel: viewModel)
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct WelcomeView: View {
    var viewModel: QuizViewModel
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // App icon/logo
            VStack(spacing: 20) {
                Image(systemName: "building.2")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("Montreal Quiz")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            
            // Description
            VStack(spacing: 15) {
                Text("Test Your Knowledge")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                
                Text("Discover fascinating facts about Montreal through \(viewModel.questions.count) engaging questions!")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
            }
            
            // Features
            VStack(spacing: 12) {
                FeatureRow(icon: "questionmark.circle", text: "\(viewModel.questions.count) Questions about Montreal")
                FeatureRow(icon: "lightbulb", text: "Detailed explanations for each answer")
                FeatureRow(icon: "chart.bar", text: "Track your score and progress")
            }
            .padding(.horizontal)
            
            Spacer()
            
            // Start button
            Button(action: {
                viewModel.startQuiz()
            }) {
                Text("Start Quiz")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 25)
            
            Text(text)
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
