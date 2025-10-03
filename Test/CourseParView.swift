import SwiftUI

struct CourseParView: View {
    let totalHoles: Int
    @State private var coursePar: String = ""
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image("golfcourse")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .blur(radius: 6)

            VStack {
                HStack {
                    Button("← Back") {
                        dismiss()
                    }
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding()
                    
                    Spacer()
                }
                
                Spacer()

                Text("What's the course par for \(totalHoles) holes?")
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding(.bottom, 40)

                TextField("Enter course par", text: $coursePar)
                    .font(.title)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.numberPad)
                    .frame(maxWidth: 200)
                    .padding(.bottom, 30)

                if let par = Int(coursePar), par > 0 {
                    NavigationLink(destination: GameView(totalHoles: totalHoles, coursePar: par)) {
                        Text("Start Round")
                            .font(.title2)
                            .frame(width: 200, height: 50)
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 40)
        }
        .navigationBarHidden(true)
    }
}

struct CourseParView_Previews: PreviewProvider {
    static var previews: some View {
        CourseParView(totalHoles: 9)
    }
}
