//
//  HangmanDrawingView.swift
//  Hangman
//
//  Created by Paul McGrath on 2/20/26.
//

import SwiftUI


/// Hangman drawing visualization
struct HangmanDrawingView: View {
    let wrongGuesses: Int
    
    var body: some View {
        Canvas { context, size in
            let width = size.width
            let height = size.height
            
            // Base
            if wrongGuesses >= 1 {
                var path = Path()
                path.move(to: CGPoint(x: width * 0.1, y: height * 0.95))
                path.addLine(to: CGPoint(x: width * 0.5, y: height * 0.95))
                context.stroke(path, with: .color(.primary), lineWidth: 4)
            }
            
            // Vertical pole
            if wrongGuesses >= 2 {
                var path = Path()
                path.move(to: CGPoint(x: width * 0.2, y: height * 0.95))
                path.addLine(to: CGPoint(x: width * 0.2, y: height * 0.1))
                context.stroke(path, with: .color(.primary), lineWidth: 4)
            }
            
            // Top horizontal pole
            if wrongGuesses >= 3 {
                var path = Path()
                path.move(to: CGPoint(x: width * 0.2, y: height * 0.1))
                path.addLine(to: CGPoint(x: width * 0.6, y: height * 0.1))
                context.stroke(path, with: .color(.primary), lineWidth: 4)
            }
            
            // Rope
            if wrongGuesses >= 4 {
                var path = Path()
                path.move(to: CGPoint(x: width * 0.6, y: height * 0.1))
                path.addLine(to: CGPoint(x: width * 0.6, y: height * 0.25))
                context.stroke(path, with: .color(.primary), lineWidth: 3)
            }
            
            // Head
            if wrongGuesses >= 5 {
                let headRadius = width * 0.08
                let headCenter = CGPoint(x: width * 0.6, y: height * 0.25 + headRadius)
                context.stroke(
                    Circle().path(in: CGRect(
                        x: headCenter.x - headRadius,
                        y: headCenter.y - headRadius,
                        width: headRadius * 2,
                        height: headRadius * 2
                    )),
                    with: .color(.primary),
                    lineWidth: 3
                )
            }
            
            // Arms
            if wrongGuesses >= 6 {
                var path = Path()
                let headBottom = height * 0.25 + width * 0.16
                path.move(to: CGPoint(x: width * 0.5, y: headBottom))
                path.addLine(to: CGPoint(x: width * 0.7, y: headBottom))
                context.stroke(path, with: .color(.primary), lineWidth: 3)
            }
            
            // Body
            if wrongGuesses >= 7 {
                var path = Path()
                let headBottom = height * 0.25 + width * 0.16
                path.move(to: CGPoint(x: width * 0.6, y: headBottom))
                path.addLine(to: CGPoint(x: width * 0.6, y: height * 0.65))
                context.stroke(path, with: .color(.primary), lineWidth: 3)
            }
            
            // Legs
            if wrongGuesses >= 8 {
                var path = Path()
                //let headBottom = height * 0.25 + width * 0.16
                path.move(to: CGPoint(x: width * 0.6, y: height * 0.65))
                path.addLine(to: CGPoint(x: width * 0.5, y: height * 0.75))
                context.stroke(path, with: .color(.primary), lineWidth: 3)
                path.move(to: CGPoint(x: width * 0.6, y: height * 0.65))
                path.addLine(to: CGPoint(x: width * 0.7, y: height * 0.75))
                context.stroke(path, with: .color(.primary), lineWidth: 3)
            }
        }
    }
}
