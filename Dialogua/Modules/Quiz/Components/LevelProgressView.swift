import SwiftUI

struct LevelProgressView: View {
    @ObservedObject private var progress = LevelProgress.shared
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Bagian \(progress.currentPart) dari \(progress.totalParts)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text("\(Int(progress.progress * 100))%")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            ProgressView(value: progress.progress, total: 1.0)
                .progressViewStyle(LinearProgressViewStyle(tint: .purple))
                .scaleEffect(x: 1, y: 1.5, anchor: .center)
        }
        .padding(.horizontal)
    }
}

#Preview {
    LevelProgressView()
}
