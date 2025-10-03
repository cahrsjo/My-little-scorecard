import SwiftUI

struct ParSelectionView: View {
    let currentHole: Int
    let totalHoles: Int
    let selectedPar: Int?
    let onParSelected: (Int) -> Void
    
    var body: some View {
        VStack {
            Text("What's the par for hole \(currentHole)?")
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .padding(.bottom, 40)

            HStack(spacing: 20) {
                ForEach([3, 4, 5], id: \.self) { par in
                    Button {
                        onParSelected(par)
                    } label: {
                        Text("\(par)")
                            .font(.title2)
                            .frame(width: 80, height: 80)
                            .background(selectedPar == par ? Color.blue : Color.gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        .padding(.bottom, 60)
    }
}

struct ParSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        ParSelectionView(currentHole: 1, totalHoles: 9, selectedPar: nil) { _ in }
    }
}
