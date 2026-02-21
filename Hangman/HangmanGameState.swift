//
//  HangmanGameState.swift
//  Hangman
//
//  Created by Paul McGrath on 2/20/26.
//

import Combine

/// Game state management
@MainActor
class HangmanGameState: ObservableObject {
    @Published var currentWord: String = ""
    @Published var guessedLetters: Set<Character> = []
    @Published var wrongGuesses: Int = 0
    
    let maxWrongGuesses = 8
    
    private let wordDictionary = WordDictionary.shared
    
    init() {
        startNewGame()
    }
    
    var displayWord: String {
        currentWord.map { char in
            guessedLetters.contains(char) ? String(char) : "_"
        }.joined()
    }
    
    var hasWon: Bool {
        currentWord.allSatisfy { guessedLetters.contains($0) }
    }
    
    var isGameOver: Bool {
        hasWon || wrongGuesses >= maxWrongGuesses
    }
    
    func guessLetter(_ letter: Character) {
        guard !isGameOver else { return }
        guard !guessedLetters.contains(letter) else { return }
        
        guessedLetters.insert(letter)
        
        if !currentWord.contains(letter) {
            wrongGuesses += 1
        }
    }
    
    func startNewGame() {
        currentWord = wordDictionary.randomWord()
        guessedLetters = []
        wrongGuesses = 0
    }
}
