
import SwiftUI

struct About_Card: View {
    var body: some View {
        VStack {
            Image("ATBG")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 230, height: 230)
                .clipped()
            Text("Our History")
                .font(Font.custom("Ubuntu-Bold", size: 30))
        }
        .padding(.bottom)
        .background(Rectangle()
            .foregroundColor(Color("Secondary"))
        )
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 4)
        .padding()
    }
}

struct About_Card_Previews: PreviewProvider {
    static var previews: some View {
        About_Card()
    }
}
