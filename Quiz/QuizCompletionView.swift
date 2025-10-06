//
//  QuizCompletionView.swift
//  Quiz
//
//  Created by Gustavo Caldas de Souza on 2025-10-02.
//

import SwiftUI

struct QuizCompletionView: View {
    @State var viewModel: QuizViewModel
    
    var scorePercentage: Double {
        return Double(viewModel.score) / Double(viewModel.questions.count) * 100
    }
    
    var performanceMessage: String {
        switch scorePercentage {
        case 90...100:
            return "Excellent! You're a Montreal expert! 🎉"
        case 70..<90:
            return "Great job! You know Montreal well! 👏"
        case 50..<70:
            return "Good effort! Keep learning about Montreal! 📚"
        default:
            return "Keep exploring Montreal to learn more! 🗺️"
        }
    }
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Completion icon
            Image(systemName: "flag.checkered")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            // Title
            Text("Quiz Complete!")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            // Score display
            VStack(spacing: 15) {
                Text("Your Score")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 10) {
                    Text("\(viewModel.score)")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundColor(.blue)
                    
                    Text("/ \(viewModel.questions.count)")
                        .font(.system(size: 30, weight: .medium))
                        .foregroundColor(.secondary)
                }
                
                Text("\(Int(scorePercentage))%")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(20)
            
            // Performance message
            Text(performanceMessage)
                .font(.title3)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal)
            
            Spacer()
            
            // Action buttons
            VStack(spacing: 15) {
                Button(action: {
                    viewModel.restartQuiz()
                }) {
                    Text("Take Quiz Again")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                
                Button(action: {
                    viewModel.quizState = .notStarted
                }) {
                    Text("Back to Home")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.blue, lineWidth: 2)
                        )
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .background(Color(.systemBackground))
    }
}

#Preview {
    let viewModel = QuizViewModel()
    viewModel.score = 4
    viewModel.quizState = .completed
    return QuizCompletionView(viewModel: viewModel)
}
