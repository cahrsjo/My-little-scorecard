// StatsSelectionView.swift
import SwiftUI

struct StatsSelectionView: View {
    let par: Int  // Add this parameter
    let fairway: Bool?
    let green: Bool?
    let putts: Int?
    let onStatsSelected: (Bool, Bool, Int) -> Void
    @State private var hitFairway: Bool? = nil
    @State private var hitGreen: Bool? = nil
    @State private var selectedPutts: Int? = nil
    
    var body: some View {
        VStack(spacing: 40) {
            Text("How did you play this hole?")
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .padding(.bottom, 20)
            
            // Fairway question - SKIP for par 3s
            if par != 3 {
                VStack(spacing: 20) {
                    Text("Did you hit the fairway?")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                    
                    HStack(spacing: 30) {
                        Button {
                            hitFairway = true
                            checkAndAdvance()
                        } label: {
                            Text("Yes")
                                .font(.title2)
                                .frame(width: 100, height: 60)
                                .background((hitFairway ?? fairway) == true ? Color.green : Color.gray.opacity(0.3))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        
                        Button {
                            hitFairway = false
                            checkAndAdvance()
                        } label: {
                            Text("No")
                                .font(.title2)
                                .frame(width: 100, height: 60)
                                .background((hitFairway ?? fairway) == false ? Color.red : Color.gray.opacity(0.3))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                }
            }
            
            // Green question
            VStack(spacing: 20) {
                Text("Did you hit the green in regulation?")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                HStack(spacing: 30) {
                    Button {
                        hitGreen = true
                        checkAndAdvance()
                    } label: {
                        Text("Yes")
                            .font(.title2)
                            .frame(width: 100, height: 60)
                            .background((hitGreen ?? green) == true ? Color.green : Color.gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    
                    Button {
                        hitGreen = false
                        checkAndAdvance()
                    } label: {
                        Text("No")
                            .font(.title2)
                            .frame(width: 100, height: 60)
                            .background((hitGreen ?? green) == false ? Color.red : Color.gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
            }
            
            // Putts question
            VStack(spacing: 20) {
                Text("How many putts?")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
                
                HStack(spacing: 15) {
                    ForEach([0, 1, 2, 3], id: \.self) { puttCount in
                        Button {
                            selectedPutts = puttCount
                            checkAndAdvance()
                        } label: {
                            Text("\(puttCount)")
                                .font(.title2)
                                .frame(width: 60, height: 60)
                                .background((selectedPutts ?? putts) == puttCount ? Color.blue : Color.gray.opacity(0.3))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .padding(.horizontal, 40)
        .onAppear {
            hitFairway = fairway
            hitGreen = green
            selectedPutts = putts
            
            // Auto-set fairway to false for par 3s
            if par == 3 {
                hitFairway = false
            }
        }
    }
    
    private func checkAndAdvance() {
        // For par 3s, use false for fairway automatically
        let fairwayValue = par == 3 ? false : hitFairway
        
        if let fairwayHit = fairwayValue, let greenHit = hitGreen, let puttCount = selectedPutts {
            onStatsSelected(fairwayHit, greenHit, puttCount)
        }
    }
}

struct StatsSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            StatsSelectionView(par: 4, fairway: nil, green: nil, putts: nil) { _, _, _ in }
            StatsSelectionView(par: 3, fairway: nil, green: nil, putts: nil) { _, _, _ in }
        }
    }
}
