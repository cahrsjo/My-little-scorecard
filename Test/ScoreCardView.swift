import SwiftUI

struct ScorecardView: View {
    let holeData: [HoleData]
    let totalHoles: Int
    let coursePar: Int
    @Environment(\.dismiss) private var dismiss
    
    private var totalPar: Int {
        holeData.reduce(0) { $0 + $1.par }
    }
    
    private var totalScore: Int {
        holeData.reduce(0) { $0 + $1.score }
    }
    
    private var scoreRelativeToPar: Int {
        totalScore - coursePar
    }
    
    private var birdieCount: Int {
        holeData.filter { $0.isBirdie }.count
    }
    
    private var eagleCount: Int {
        holeData.filter { $0.isEagle }.count
    }
    
    private var albatrossCount: Int {
        holeData.filter { $0.isAlbatross }.count
    }
    
    private var holeInOneCount: Int {
        holeData.filter { $0.isHoleInOne }.count
    }
    
    private var parCount: Int {
        holeData.filter { $0.score == $0.par }.count
    }
    
    private var fairwaysHit: Int {
        holeData.filter { $0.hitFairway }.count
    }
    
    private var greensInRegulation: Int {
        holeData.filter { $0.hitGreen }.count
    }

    private var totalPutts: Int {
        holeData.reduce(0) { $0 + $1.putts }
    }

    private var averagePutts: Double {
        Double(totalPutts) / Double(totalHoles)
    }
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(spacing: 0) {
                // Header
                Text("SCORECARD")
                    .font(.system(size: 28, weight: .bold, design: .monospaced))
                    .foregroundColor(.white)
                    .padding(.bottom, 25)
                
                // Scorecard table - horizontally scrollable, aligned to left
                HStack {
                    ScrollView(.horizontal, showsIndicators: true) {
                        VStack(spacing: 0) {
                            // Header row
                            HStack(spacing: 0) {
                                Text("HOLE")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.black.opacity(0.8))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(1...totalHoles, id: \.self) { hole in
                                    Text("\(hole)")
                                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                                        .frame(width: 40, height: 35)
                                        .background(Color.black.opacity(0.8))
                                        .foregroundColor(.white)
                                        .border(Color.white, width: 0.5)
                                }
                                
                                Text("TOT")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.black.opacity(0.8))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                            
                            // Par row
                            HStack(spacing: 0) {
                                Text("PAR")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.gray.opacity(0.3))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(holeData, id: \.hole) { hole in
                                    Text("\(hole.par)")
                                        .font(.system(size: 12, weight: .semibold, design: .monospaced))
                                        .frame(width: 40, height: 35)
                                        .background(Color.gray.opacity(0.3))
                                        .foregroundColor(.white)
                                        .border(Color.white, width: 0.5)
                                }
                                
                                Text("\(totalPar)")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.gray.opacity(0.3))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                            
                            // Score row
                            HStack(spacing: 0) {
                                Text("SCORE")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.blue.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(holeData, id: \.hole) { hole in
                                    ZStack {
                                        Rectangle()
                                            .fill(Color.blue.opacity(0.6))
                                            .frame(width: 40, height: 35)
                                            .border(Color.white, width: 0.5)
                                        
                                        let diff = hole.score - hole.par
                                        let symbolSize: CGFloat = 24
                                        
                                        if hole.isHoleInOne || hole.isAlbatross || hole.isEagle {
                                            // Double circles for HIO/Albatross/Eagle
                                            Circle()
                                                .stroke(Color.red, lineWidth: 1.5)
                                                .frame(width: symbolSize, height: symbolSize)
                                            Circle()
                                                .stroke(Color.red, lineWidth: 1.5)
                                                .frame(width: symbolSize * 0.6, height: symbolSize * 0.6)
                                        } else if hole.isBirdie {
                                            // Single circle for birdie
                                            Circle()
                                                .stroke(Color.red, lineWidth: 1.5)
                                                .frame(width: symbolSize, height: symbolSize)
                                        } else if diff >= 2 { // Double bogey or worse
                                            // Double squares
                                            Rectangle()
                                                .stroke(Color.black, lineWidth: 1.5)
                                                .frame(width: symbolSize, height: symbolSize)
                                            Rectangle()
                                                .stroke(Color.black, lineWidth: 1.5)
                                                .frame(width: symbolSize * 0.6, height: symbolSize * 0.6)
                                        } else if diff == 1 { // Single bogey
                                            // Single square
                                            Rectangle()
                                                .stroke(Color.black, lineWidth: 1.5)
                                                .frame(width: symbolSize, height: symbolSize)
                                        }
                                        
                                        Text("\(hole.score)")
                                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                                            .foregroundColor(.white)
                                    }
                                }
                                
                                Text("\(totalScore)")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.blue.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                            
                            // Fairway row
                            HStack(spacing: 0) {
                                Text("FWY")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.green.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(holeData, id: \.hole) { hole in
                                    Text(hole.hitFairway ? "✓" : "✗")
                                        .font(.system(size: 14, weight: .bold))
                                        .frame(width: 40, height: 35)
                                        .background(Color.green.opacity(0.6))
                                        .foregroundColor(hole.hitFairway ? .white : .red)
                                        .border(Color.white, width: 0.5)
                                }
                                
                                Text("\(fairwaysHit)/\(totalHoles)")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.green.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                            
                            // Green row
                            HStack(spacing: 0) {
                                Text("GIR")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.purple.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(holeData, id: \.hole) { hole in
                                    Text(hole.hitGreen ? "✓" : "✗")
                                        .font(.system(size: 14, weight: .bold))
                                        .frame(width: 40, height: 35)
                                        .background(Color.purple.opacity(0.6))
                                        .foregroundColor(hole.hitGreen ? .white : .red)
                                        .border(Color.white, width: 0.5)
                                }
                                
                                Text("\(greensInRegulation)/\(totalHoles)")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.purple.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                            
                            HStack(spacing: 0) {
                                Text("PUTTS")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.orange.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                                
                                ForEach(holeData, id: \.hole) { hole in
                                    Text("\(hole.putts)")
                                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                                        .frame(width: 40, height: 35)
                                        .background(Color.orange.opacity(0.6))
                                        .foregroundColor(.white)
                                        .border(Color.white, width: 0.5)
                                }
                                
                                Text("\(totalPutts)")
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .frame(width: 50, height: 35)
                                    .background(Color.orange.opacity(0.6))
                                    .foregroundColor(.white)
                                    .border(Color.white, width: 0.5)
                            }
                        }
                    }
                    Spacer()
                }
                .padding(.leading, 52)
                .padding(.trailing, 52)
                
                // Summary stats
                VStack(spacing: 20) {
                    HStack(spacing: 30) {
                        VStack(spacing: 6) {
                            Text("\(totalScore)")
                                .font(.system(size: 32, weight: .bold, design: .monospaced))
                                .foregroundColor(.white)
                            Text("TOTAL SCORE")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 6) {
                            Text(scoreRelativeToPar > 0 ? "+\(scoreRelativeToPar)" : "\(scoreRelativeToPar)")
                                .font(.system(size: 32, weight: .bold, design: .monospaced))
                                .foregroundColor(scoreRelativeToPar == 0 ? .green : scoreRelativeToPar < 0 ? .blue : .red)
                            Text("TO COURSE PAR (\(coursePar))")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 3) {
                            Text(String(format: "%.1f", averagePutts))
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.yellow)
                            Text("AVG PUTTS")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.top, 25)
                    
                    // Score breakdown
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                        if holeInOneCount > 0 {
                            VStack(spacing: 3) {
                                Text("\(holeInOneCount)")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(Color(red: 1.0, green: 0.84, blue: 0.0))
                                Text("HOLE IN ONE")
                                    .font(.system(size: 9, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        if albatrossCount > 0 {
                            VStack(spacing: 3) {
                                Text("\(albatrossCount)")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.purple)
                                Text("ALBATROSS")
                                    .font(.system(size: 9, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        if eagleCount > 0 {
                            VStack(spacing: 3) {
                                Text("\(eagleCount)")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.blue)
                                Text("EAGLES")
                                    .font(.system(size: 9, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        VStack(spacing: 3) {
                            Text("\(birdieCount)")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.orange)
                            Text("BIRDIES")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 3) {
                            Text("\(parCount)")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.green)
                            Text("PARS")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 3) {
                            Text("\(Int((Double(fairwaysHit) / Double(totalHoles)) * 100))%")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.cyan)
                            Text("FAIRWAYS")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 3) {
                            Text("\(Int((Double(greensInRegulation) / Double(totalHoles)) * 100))%")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.mint)
                            Text("GREENS")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 15)
                    
                    // New Round button
                    Button("New Round") {
                        dismiss()
                    }
                    .font(.title2)
                    .frame(width: 200, height: 50)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.top, 20)
                    
                    // Legend
                    VStack(spacing: 12) {
                        Text("LEGEND")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                        
                        VStack(spacing: 8) {
                            HStack(spacing: 20) {
                                HStack(spacing: 5) {
                                    Circle()
                                        .stroke(Color.red, lineWidth: 1.5)
                                        .frame(width: 16, height: 16)
                                    Text("Birdie")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                                
                                HStack(spacing: 5) {
                                    ZStack {
                                        Circle()
                                            .stroke(Color.red, lineWidth: 1.5)
                                            .frame(width: 16, height: 16)
                                        Circle()
                                            .stroke(Color.red, lineWidth: 1.5)
                                            .frame(width: 10, height: 10)
                                    }
                                    Text("Eagle/HIO/Albatross")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                            }
                            
                            HStack(spacing: 20) {
                                HStack(spacing: 5) {
                                    Rectangle()
                                        .stroke(Color.black, lineWidth: 1.5)
                                        .frame(width: 14, height: 14)
                                    Text("Bogey")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                                
                                HStack(spacing: 5) {
                                    ZStack {
                                        Rectangle()
                                            .stroke(Color.black, lineWidth: 1.5)
                                            .frame(width: 14, height: 14)
                                        Rectangle()
                                            .stroke(Color.black, lineWidth: 1.5)
                                            .frame(width: 8, height: 8)
                                    }
                                    Text("Double Bogey+")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
                    .padding(.top, 15)
                }
                
                Spacer(minLength: 30)
            }
            .padding(.vertical, 15)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
    }
}

struct ScorecardView_Previews: PreviewProvider {
    static var previews: some View {
        let sampleData = [
            HoleData(hole: 1, par: 4, score: 1, hitFairway: true, hitGreen: true, putts: 1), // Hole in one
            HoleData(hole: 2, par: 3, score: 4, hitFairway: false, hitGreen: false, putts: 2), // Bogey
            HoleData(hole: 3, par: 5, score: 2, hitFairway: true, hitGreen: false, putts: 3), // Albatross
            HoleData(hole: 4, par: 4, score: 6, hitFairway: true, hitGreen: true, putts: 4), // Double bogey
            HoleData(hole: 5, par: 3, score: 1, hitFairway: true, hitGreen: true, putts: 1), // Eagle
            HoleData(hole: 6, par: 4, score: 3, hitFairway: false, hitGreen: true, putts: 1), // Birdie
            HoleData(hole: 7, par: 5, score: 5, hitFairway: true, hitGreen: false, putts: 1), // Par
            HoleData(hole: 8, par: 3, score: 3, hitFairway: false, hitGreen: true, putts: 1), // Par
            HoleData(hole: 9, par: 4, score: 7, hitFairway: true, hitGreen: true, putts: 1) // Triple bogey
        ]
        ScorecardView(holeData: sampleData, totalHoles: 9, coursePar: 36)
    }
}
