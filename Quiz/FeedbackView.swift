//
//  FeedbackView.swift
//  Quiz
//
//  Created by Gustavo Caldas de Souza on 2025-10-02.
//

import SwiftUI

struct FeedbackView: View {
    @State var viewModel: QuizViewModel
    
    var body: some View {
        VStack(spacing: 30) {
            // Progress indicator
            HStack {
                Text("Question \(viewModel.currentQuestionIndex + 1) of \(viewModel.questions.count)")
                    .font(.headline)
                    .foregroundColor(.secondary)
                Spacer()
                Text("Score: \(viewModel.score)")
                    .font(.headline)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)
            
            Spacer()
            
            // Feedback content
            VStack(spacing: 25) {
                // Correct/Incorrect indicator
                VStack(spacing: 15) {
                    Image(systemName: viewModel.isCorrectAnswer() ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(viewModel.isCorrectAnswer() ? .green : .red)
                    
                    Text(viewModel.isCorrectAnswer() ? "Correct!" : "Incorrect")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(viewModel.isCorrectAnswer() ? .green : .red)
                }
                
                // Show correct answer if user was wrong
                if !viewModel.isCorrectAnswer() {
                    VStack(spacing: 10) {
                        Text("The correct answer is:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        Text(viewModel.currentQuestion.correctAnswer)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)
                            .padding()
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                
                // Explanation
                VStack(spacing: 10) {
                    Text("Explanation")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text(viewModel.currentQuestion.explanation)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
            
            Spacer()
            
            // Next button
            Button(action: {
                viewModel.nextQuestion()
            }) {
                Text(viewModel.isLastQuestion ? "View Results" : "Next Question")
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
        .background(Color(.systemBackground))
    }
}

#Preview {
    let viewModel = QuizViewModel()
    viewModel.selectedAnswerIndex = 0
    viewModel.showingFeedback = true
    return FeedbackView(viewModel: viewModel)
}
