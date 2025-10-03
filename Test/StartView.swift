import SwiftUI

struct StartView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Image("golfcourse")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .blur(radius: 6)

                VStack {
                    Spacer()

                    Text("Playing 9 or 18 today?")
                        .font(.largeTitle)
                        .bold()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .padding(.bottom, 40)

                    HStack(spacing: 20) {
                        ForEach([9, 18], id: \.self) { number in
                            NavigationLink(destination: CourseParView(totalHoles: number)) {
                                Text("\(number)")
                                    .font(.title)
                                    .frame(width: 100, height: 100)
                                    .background(Color.gray.opacity(0.3))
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
    }
}

struct StartView_Previews: PreviewProvider {
    static var previews: some View {
        StartView()
    }
}
