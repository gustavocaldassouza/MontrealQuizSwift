//
//  QuizModels.swift
//  Quiz
//
//  Created by Gustavo Caldas de Souza on 2025-10-02.
//

import Foundation
import Observation

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let options: [String]
    let correctAnswerIndex: Int
    let explanation: String
    
    var correctAnswer: String {
        return options[correctAnswerIndex]
    }
}

enum QuizState {
    case notStarted
    case inProgress
    case showingFeedback
    case completed
}

@Observable
class QuizViewModel {
    var currentQuestionIndex = 0
    var selectedAnswerIndex: Int? = nil
    var quizState: QuizState = .notStarted
    var score = 0
    var showingFeedback = false
    
    let questions: [Question] = [
        Question(
            text: "What is the official language of Montreal?",
            options: ["English only", "French only", "Both English and French", "Spanish"],
            correctAnswerIndex: 2,
            explanation: "Montreal is located in Quebec, where French is the official language, but the city is officially bilingual with both French and English widely spoken."
        ),
        Question(
            text: "Which mountain gives Montreal its name?",
            options: ["Mount Royal", "Mount Washington", "Mount Logan", "Mount Tremblant"],
            correctAnswerIndex: 0,
            explanation: "Montreal gets its name from Mount Royal (Mont-Royal in French), the triple-peaked hill located in the heart of the city. The city was originally called 'Ville-Marie' but later took its name from this prominent geographical feature."
        ),
        Question(
            text: "What is Montreal's famous underground city called?",
            options: ["The Metro", "RESO", "Underground Montreal", "The Tunnels"],
            correctAnswerIndex: 1,
            explanation: "RESO (from the French 'réseau', meaning network) is Montreal's extensive underground pedestrian network. It connects shopping centers, hotels, offices, and metro stations, spanning over 33 kilometers and allowing people to navigate downtown without going outside."
        ),
        Question(
            text: "Which famous circus originated in Montreal?",
            options: ["Ringling Bros", "Cirque du Soleil", "Big Apple Circus", "Circus Krone"],
            correctAnswerIndex: 1,
            explanation: "Cirque du Soleil was founded in Montreal in 1984 by Guy Laliberté and Gilles Ste-Croix. It started as a small troupe of street performers and has since become one of the world's most famous circus companies, known for its artistic and theatrical approach to circus arts."
        ),
        Question(
            text: "What is the name of Montreal's historic district?",
            options: ["Old Port", "Vieux-Montréal", "Historic Quarter", "Downtown Core"],
            correctAnswerIndex: 1,
            explanation: "Vieux-Montréal (Old Montreal) is the historic district of Montreal, featuring cobblestone streets, historic buildings from the 17th, 18th, and 19th centuries, including the Notre-Dame Basilica and Place Jacques-Cartier."
        ),
        Question(
            text: "Which river runs through Montreal?",
            options: ["Ottawa River", "St. Lawrence River", "Richelieu River", "Saguenay River"],
            correctAnswerIndex: 1,
            explanation: "The St. Lawrence River runs through Montreal. The city is actually built on an island (Island of Montreal) in the St. Lawrence River, making it one of the few major cities in the world located entirely on an island."
        )
    ]
    
    var currentQuestion: Question {
        return questions[currentQuestionIndex]
    }
    
    var isLastQuestion: Bool {
        return currentQuestionIndex == questions.count - 1
    }
    
    func startQuiz() {
        quizState = .inProgress
        currentQuestionIndex = 0
        selectedAnswerIndex = nil
        score = 0
        showingFeedback = false
    }
    
    func selectAnswer(_ index: Int) {
        selectedAnswerIndex = index
    }
    
    func submitAnswer() {
        guard let selectedIndex = selectedAnswerIndex else { return }
        
        if selectedIndex == currentQuestion.correctAnswerIndex {
            score += 1
        }
        
        showingFeedback = true
        quizState = .showingFeedback
    }
    
    func nextQuestion() {
        showingFeedback = false
        selectedAnswerIndex = nil
        
        if isLastQuestion {
            quizState = .completed
        } else {
            currentQuestionIndex += 1
            quizState = .inProgress
        }
    }
    
    func restartQuiz() {
        currentQuestionIndex = 0
        selectedAnswerIndex = nil
        quizState = .notStarted
        score = 0
        showingFeedback = false
    }
    
    func isCorrectAnswer() -> Bool {
        guard let selectedIndex = selectedAnswerIndex else { return false }
        return selectedIndex == currentQuestion.correctAnswerIndex
    }
}
