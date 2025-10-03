import SwiftUI

struct ScoreSelectionView: View {
    let par: Int
    let selectedScore: Int?
    let onScoreSelected: (Int) -> Void
    
    var body: some View {
        VStack {
            Text("What's your score?")
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .padding(.bottom, 40)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 15) {
                ForEach(1...7, id: \.self) { score in
                    Button {
                        onScoreSelected(score)
                    } label: {
                        Text("\(score)")
                            .font(.title2)
                            .frame(width: 60, height: 60)
                            .background(selectedScore == score ? Color.blue : Color.gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                
                Button {
                    onScoreSelected(8)
                } label: {
                    Text("8+")
                        .font(.title2)
                        .frame(width: 60, height: 60)
                        .background(selectedScore == 8 ? Color.blue : Color.gray.opacity(0.3))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        .padding(.bottom, 60)
    }
}

struct ScoreSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        ScoreSelectionView(par: 4, selectedScore: nil) { _ in }
    }
}
