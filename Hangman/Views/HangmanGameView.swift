//
//  HangmanGameView.swift
//  Hangman
//
//  Created by Paul McGrath on 2/20/26.
//

import SwiftUI
import Combine

/// Main Hangman game view
struct HangmanGameView: View {
    @StateObject private var gameState = HangmanGameState()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // Game status
                Text("Hangman")
                    .font(.largeTitle)
                    .bold()
                
                // Lives remaining
                HStack(spacing: 8) {
                    ForEach(0..<gameState.maxWrongGuesses, id: \.self) { index in
                        Image(systemName: index < gameState.wrongGuesses ? "heart.fill" : "heart")
                            .foregroundStyle(index < gameState.wrongGuesses ? .red : .pink)
                            .font(.title2)
                    }
                }
                .padding()
                
                // Hangman drawing
                HangmanDrawingView(wrongGuesses: gameState.wrongGuesses)
                    .frame(maxHeight: .infinity)
                    .padding()
                
                // Word display
                HStack(spacing: 12) {
                    ForEach(Array(gameState.displayWord.enumerated()), id: \.offset) { _, char in
                        
                        Text(String(char))
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .frame(width: 30, height: 50)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                .fill(char == "_" ? Color.gray.opacity(0.2) : Color.blue.opacity(0.3))
                            )
                    }
                }
                .padding()
                
                // Game over or win message
                if gameState.isGameOver {
                    VStack(spacing: 10) {
                        Text(gameState.hasWon ? "🎉 You Won!" : "😢 Game Over")
                            .font(.title)
                            .bold()
                            .foregroundStyle(gameState.hasWon ? .green : .red)
                        
                        if !gameState.hasWon {
                            Text("The word was: \(gameState.currentWord)")
                                .font(.headline)
                        }
                        
                        Button(action: gameState.startNewGame) {
                            Text("New Game")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 30)
                                .padding(.vertical, 12)
                                .background(
                                    Capsule()
                                        .fill(Color.blue)
                                )
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                    .frame(height: 150)
                    .padding()
                } else {

                //Spacer()
                    
                // Keyboard
                //if !gameState.isGameOver {
                    VStack(spacing :10) {
                        KeyboardView(
                            guessedLetters: gameState.guessedLetters,
                            onLetterTapped: { letter in
                                gameState.guessLetter(letter)
                            }
                        )
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                }
            }
            .padding()
        }
    }
}
