//
//  QuestionView.swift
//  Quiz
//
//  Created by Gustavo Caldas de Souza on 2025-10-02.
//

import SwiftUI

struct QuestionView: View {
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
            
            // Progress bar
            ProgressView(value: Double(viewModel.currentQuestionIndex + 1), total: Double(viewModel.questions.count))
                .progressViewStyle(LinearProgressViewStyle(tint: .blue))
                .padding(.horizontal)
            
            Spacer()
            
            // Question text
            VStack(spacing: 20) {
                Text(viewModel.currentQuestion.text)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                // Answer options
                VStack(spacing: 15) {
                    ForEach(Array(viewModel.currentQuestion.options.enumerated()), id: \.offset) { index, option in
                        OptionButton(
                            text: option,
                            isSelected: viewModel.selectedAnswerIndex == index,
                            action: {
                                viewModel.selectAnswer(index)
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
            
            Spacer()
            
            // Submit button
            Button(action: {
                viewModel.submitAnswer()
            }) {
                Text("Submit Answer")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.selectedAnswerIndex != nil ? Color.blue : Color.gray)
                    .cornerRadius(12)
            }
            .disabled(viewModel.selectedAnswerIndex == nil)
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .background(Color(.systemBackground))
    }
}

struct OptionButton: View {
    let text: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(text)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(isSelected ? .white : .primary)
                Spacer()
            }
            .padding()
            .background(isSelected ? Color.blue : Color(.systemGray6))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    QuestionView(viewModel: QuizViewModel())
}
