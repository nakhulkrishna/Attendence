import SwiftUI

struct CustomAppBar: View {
    var userName: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12, ) {

            // Greeting
            Text(getGreeting())
                .font(.subheadline)
                .foregroundColor(.gray)

            // Name
            Text(userName)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.black)

            // Date and Notification Icon
            HStack {
                Text(getCurrentDate())
                    .font(.system(size: 15))
                    .foregroundColor(.black)
                    .  fontWeight(.medium)

                Spacer()
                // Location Widget
                LocationWidget()

              
            }

           
        }
        .padding()
        .background()
    }

    private func getCurrentDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "EEEE, d MMMM yyyy"
        return dateFormatter.string(from: Date())
    }

    private func getGreeting() -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12: return "Good Morning"
        case 12..<17: return "Good Afternoon"
        case 17..<21: return "Good Evening"
        default: return "Good Night"
        }
    }
}

struct LocationWidget: View {
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "location.fill")
                .foregroundColor(.white)

            Text("West Jakarta")
                .font(.system(size: 14))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.green)
        .cornerRadius(30)
    }
}
