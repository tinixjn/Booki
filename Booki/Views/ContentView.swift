import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = LibraryViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(viewModel.books) { book in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(book.title)
                                .font(.headline)
                                .foregroundColor(.bookiText)
                            
                            Text(book.author)
                                .font(.subheadline)
                                .foregroundColor(.bookiOlive)
                            
                            ProgressView(value: book.progress)
                                .tint(.bookiOlive)
                            
                            HStack {
                                Text(book.status.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.bookiText)
                                Spacer()
                                Text("\(book.currentPage)/\(book.totalPages) стор.")
                                    .font(.caption)
                                    .foregroundColor(.bookiOlive)
                            }
                        }
                        .padding()
                        .background(Color.bookiSand.opacity(0.35))
                        .cornerRadius(16)
                    }
                }
                .padding()
            }
            .background(Color.bookiBackground.ignoresSafeArea())
            .navigationTitle("Моя бібліотека")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}