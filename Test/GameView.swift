import SwiftUI

struct HoleData {
    let hole: Int
    let par: Int
    let score: Int
    let hitFairway: Bool
    let hitGreen: Bool
    let putts: Int
    
    var isBirdie: Bool {
        return score == par - 1
    }
    
    var isEagle: Bool {
        return score == par - 2
    }
    
    var isAlbatross: Bool {
        return score == par - 3
    }
    
    var isHoleInOne: Bool {
        return score == 1
    }
    
    var isBogey: Bool {
        return score == par + 1
    }
}

struct GameView: View {
    let totalHoles: Int
    let coursePar: Int
    @State private var currentHole = 1
    @State private var gameState: GameState = .selectingPar
    @State private var selectedPar: Int? = nil
    @State private var selectedScore: Int? = nil
    @State private var hitFairway: Bool? = nil
    @State private var hitGreen: Bool? = nil
    @State private var putts: Int? = nil
    @State private var holeData: [HoleData] = []
    @Environment(\.dismiss) private var dismiss
    
    enum GameState {
        case selectingPar
        case selectingScore
        case celebrating
        case selectingStats
        case showingSummary
    }
    
    var body: some View {
        ZStack {
            Image("golfcourse")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .blur(radius: 6)
            
            VStack {
                // Navigation header
                HStack {
                    Button("← Back") {
                        goBack()
                    }
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding(.leading, 62)
                    
                    Spacer()
                    
                    if gameState != .showingSummary {
                        Text("Hole \(currentHole)/\(totalHoles)")
                            .font(.title2)
                            .foregroundColor(.white)
                            .bold()
                    } else {
                        Text("Final Score")
                            .font(.title2)
                            .foregroundColor(.white)
                            .bold()
                    }
                    
                    Spacer()
                    
                    if canGoForward() {
                        Button("Skip →") {
                            goForward()
                        }
                        .font(.title3)
                        .foregroundColor(.white)
                        .padding(.trailing, 62)
                    } else {
                        Spacer()
                            .frame(width: 80)
                    }
                }
                .padding(.top, 20)
                
                Spacer()
                
                if gameState == .selectingPar {
                    ParSelectionView(
                        currentHole: currentHole,
                        totalHoles: totalHoles,
                        selectedPar: selectedPar,
                        onParSelected: { par in
                            selectedPar = par
                            gameState = .selectingScore
                        }
                    )
                } else if gameState == .selectingScore {
                    ScoreSelectionView(
                        par: selectedPar ?? 4,
                        selectedScore: selectedScore,
                        onScoreSelected: { score in
                            selectedScore = score
                            let par = selectedPar ?? 4
                            let diff = score - par
                            
                            if score == 1 || diff <= -1 || diff == 0 {
                                gameState = .celebrating
                            } else {
                                gameState = .selectingStats
                            }
                        }
                    )
                } else if gameState == .celebrating {
                    CelebrationView(
                        onComplete: {
                            gameState = .selectingStats
                        },
                        par: selectedPar ?? 4,
                        score: selectedScore ?? 4
                    )
                } else if gameState == .selectingStats {
                    StatsSelectionView(
                        par: selectedPar ?? 4,  // Add this line
                        fairway: hitFairway,
                        green: hitGreen,
                        putts: putts,
                        onStatsSelected: { fairway, green, puttCount in
                            hitFairway = fairway
                            hitGreen = green
                            putts = puttCount
                            advanceToNextHole()
                        }
                    )
                } else if gameState == .showingSummary {
                    ScorecardView(holeData: holeData, totalHoles: totalHoles, coursePar: coursePar)
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    private func goBack() {
        if gameState == .selectingPar && currentHole > 1 {
            // Go to previous hole's completed data
            currentHole -= 1
            if let previousHole = holeData.last {
                selectedPar = previousHole.par
                selectedScore = previousHole.score
                hitFairway = previousHole.hitFairway
                hitGreen = previousHole.hitGreen
                putts = previousHole.putts  // Add this
                holeData.removeLast()
                gameState = .selectingStats
            }
        } else if gameState == .selectingScore {
            gameState = .selectingPar
        } else if gameState == .selectingStats {
            gameState = .selectingScore
        } else if gameState == .showingSummary {
            // Go back to last hole
            if !holeData.isEmpty {
                currentHole = totalHoles
                if let lastHole = holeData.last {
                    selectedPar = lastHole.par
                    selectedScore = lastHole.score
                    hitFairway = lastHole.hitFairway
                    hitGreen = lastHole.hitGreen
                    putts = lastHole.putts  // Add this
                    holeData.removeLast()
                    gameState = .selectingStats
                }
            } else {
                dismiss()
            }
        } else {
            // Go back to course selection
            dismiss()
        }
    }
    
    private func goForward() {
        // Skip current step with default values
        if gameState == .selectingPar {
            selectedPar = 4
            gameState = .selectingScore
        } else if gameState == .selectingScore {
            selectedScore = selectedPar ?? 4
            gameState = .selectingStats
        } else if gameState == .selectingStats {
            hitFairway = false
            hitGreen = false
            putts = 2  // Add default putts
            advanceToNextHole()
        }
    }
    
    private func canGoForward() -> Bool {
        return gameState != .showingSummary && gameState != .celebrating
    }
    
    private func advanceToNextHole() {
        // Save current hole data
        if let par = selectedPar, let score = selectedScore, let fairway = hitFairway, let green = hitGreen, let puttCount = putts {
            let hole = HoleData(hole: currentHole, par: par, score: score, hitFairway: fairway, hitGreen: green, putts: puttCount)
            holeData.append(hole)
        }
        
        if currentHole < totalHoles {
            currentHole += 1
            gameState = .selectingPar
            selectedPar = nil
            selectedScore = nil
            hitFairway = nil
            hitGreen = nil
            putts = nil  // Add this
        } else {
            // Game completed - show summary
            gameState = .showingSummary
        }
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView(totalHoles: 9, coursePar: 36)
    }
}
