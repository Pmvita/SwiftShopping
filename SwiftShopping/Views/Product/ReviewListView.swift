import SwiftUI

struct ReviewListView: View {
    let productId: String
    @EnvironmentObject var dataService: DataService
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var reviews: [Review] {
        dataService.getReviews(for: productId).sorted { $0.date > $1.date }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Reviews")
                .font(.title2)
                .fontWeight(.bold)
            
            if reviews.isEmpty {
                Text("No reviews yet")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            } else {
                ForEach(reviews) { review in
                    ReviewRowView(review: review)
                    Divider()
                }
            }
        }
        .padding(.vertical)
    }
}

struct ReviewRowView: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(review.userName)
                    .font(.headline)
                
                Spacer()
                
                Text(review.formattedDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            HStack(spacing: 4) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= review.rating ? "star.fill" : "star")
                        .foregroundColor(star <= review.rating ? .yellow : .gray)
                        .font(.caption)
                }
            }
            
            Text(review.comment)
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}


