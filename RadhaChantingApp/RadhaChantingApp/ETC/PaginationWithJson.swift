//
//  PaginationWithJson.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 22/09/25.
//


//import SwiftUI
//
//// MARK: - Model
//struct Photo: Codable, Identifiable {
//    let albumID, id: Int
//    let title: String
//    let url: String
//    let thumbnailUrl: String   // 👈 सही नाम
//    
//    enum CodingKeys: String, CodingKey {
//        case albumID = "albumId"
//        case id, title, url, thumbnailUrl
//    }
//}
//
//// MARK: - ViewModel
//class PhotoViewModel: ObservableObject {
//    @Published var photos: [Photo] = []
//    private var allPhotos: [Photo] = []
//    
//    private let pageSize = 7   // ek time pe 7 images
//    private var currentPage = 0
//    
//    init() {
//        fetchPhotos()
//    }
//    
//    func fetchPhotos() {
//        guard let url = URL(string: "https://jsonplaceholder.typicode.com/photos") else { return }
//        
//        URLSession.shared.dataTask(with: url) { data, _, error in
//            if let data = data {
//                if let decoded = try? JSONDecoder().decode([Photo].self, from: data) {
//                    DispatchQueue.main.async {
//                        self.allPhotos = decoded
//                        self.loadMore()   // pehle 7 load karo
//                    }
//                } else {
//                    print("❌ JSON Decode failed")
//                }
//            } else if let error = error {
//                print("❌ Network error:", error.localizedDescription)
//            }
//        }.resume()
//    }
//    
//    func loadMore() {
//        let start = currentPage * pageSize
//        let end = min(start + pageSize, allPhotos.count)
//        
//        if start < end {
//            let newPhotos = Array(allPhotos[start..<end])
//            photos.append(contentsOf: newPhotos)
//            currentPage += 1
//            print("✅ Loaded photos count: \(photos.count)")
//        }
//    }
//}
//
//// MARK: - View
//struct PaginationWithJsonGrid: View {
//    @StateObject private var vm = PhotoViewModel()
//    
//    // ✅ 3 column grid layout
//    let columns = [
//        GridItem(.flexible()),
//        GridItem(.flexible()),
//        GridItem(.flexible())
//    ]
//    
//    var body: some View {
//        NavigationView {
//            ScrollView {
//                LazyVGrid(columns: columns, spacing: 16) {
//                    ForEach(vm.photos) { photo in
//                        VStack {
//                            AsyncImage(url: URL(string: photo.thumbnailUrl)) { phase in
//                                if let image = phase.image {
//                                    image.resizable()
//                                         .scaledToFill()
//                                         .frame(width: 100, height: 100)
//                                         .clipShape(RoundedRectangle(cornerRadius: 10))
//                                         .shadow(radius: 3)
//                                } else {
//                                    Color.clear
//                                        .frame(width: 100, height: 100) // 👈 blank rakha
//                                }
//                            }
//                            
//                            Text(photo.title)
//                                .font(.caption2)
//                                .lineLimit(1)
//                                .frame(width: 100)
//                        }
//                        .onAppear {
//                            if photo.id == vm.photos.last?.id {
//                                vm.loadMore() // ✅ next 7 load
//                            }
//                        }
//                    }
//                }
//                .padding()
//            }
//            .navigationTitle("Photos Grid")
//        }
//    }
//}
//
//// MARK: - Preview
//#Preview {
//    PaginationWithJsonGrid()
//}


import SwiftUI
import Foundation

// MARK: - Model
struct Photo: Codable, Identifiable, Equatable {
    let albumId, id: Int
    let title: String
    let url: String
    let thumbnailUrl: String   // ✅ must match JSON key
}

// MARK: - ViewModel
@MainActor
class PhotoViewModel: ObservableObject {
    @Published var photos: [Photo] = []
    
    private var allPhotos: [Photo] = []
    private let pageSize = 7
    private var currentPage = 0

    init() {
        fetchPhotos()
    }

    func fetchPhotos() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/photos") else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                if let decoded = try? JSONDecoder().decode([Photo].self, from: data) {
                    DispatchQueue.main.async {
                        self.allPhotos = decoded
                        self.loadMore()  // pehle 7 images load karo
                    }
                } else {
                    print("❌ JSON decode failed")
                }
            } else if let error = error {
                print("❌ Network error:", error.localizedDescription)
            }
        }.resume()
    }

    func loadMore() {
        let start = currentPage * pageSize
        let end = min(start + pageSize, allPhotos.count)
        guard start < end else { return }

        let nextPhotos = allPhotos[start..<end]
        photos.append(contentsOf: nextPhotos)
        currentPage += 1
        print("✅ Loaded photos count: \(photos.count)")
    }
}

// MARK: - View
struct PhotosGridView: View {
    @StateObject private var vm = PhotoViewModel()
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(vm.photos) { photo in
                        VStack {
                            AsyncImage(url: URL(string: photo.thumbnailUrl)) { image in
                                image.resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            } placeholder: {
                                Color.gray.opacity(0.2)
                                    .frame(width: 100, height: 100)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            }
                            
                            Text(photo.title)
                                .font(.caption2)
                                .lineLimit(1)
                                .frame(width: 100)
                        }
                        .onAppear {
                            // Last image appear hote hi next page load
                            if photo.id == vm.photos.last?.id {
                                vm.loadMore()
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Photos Grid")
        }
    }
}

// MARK: - Preview
#Preview {
    PhotosGridView()
}
