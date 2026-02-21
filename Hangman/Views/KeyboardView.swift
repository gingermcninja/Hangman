//
//  KeyboardView.swift
//  Hangman
//
//  Created by Paul McGrath on 2/20/26.
//

import SwiftUI

/// Virtual keyboard view
struct KeyboardView: View {
    let guessedLetters: Set<Character>
    let onLetterTapped: (Character) -> Void
    
    let rows = [
        ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"],
        ["A", "S", "D", "F", "G", "H", "J", "K", "L"],
        ["Z", "X", "C", "V", "B", "N", "M"]
    ]
    
    var body: some View {
        VStack(spacing: 8) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 6) {
                    ForEach(row, id: \.self) { letter in
                        KeyButton(
                            letter: letter,
                            isGuessed: guessedLetters.contains(Character(letter.lowercased())),
                            onTap: {
                                onLetterTapped(Character(letter.lowercased()))
                            }
                        )
                    }
                }
            }
        }
    }
}

/// Individual key button
struct KeyButton: View {
    let letter: String
    let isGuessed: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(letter)
                .font(.system(size: 20, weight: .semibold))
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isGuessed ? Color.gray.opacity(0.3) : Color.blue)
                )
                .foregroundStyle(isGuessed ? .gray : .white)
        }
        .disabled(isGuessed)
    }
}
