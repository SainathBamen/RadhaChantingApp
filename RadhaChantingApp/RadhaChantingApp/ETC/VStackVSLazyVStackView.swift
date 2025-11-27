//
//  VStackVSLazyVStackView.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 22/09/25.
//

import SwiftUI

struct VStackVSLazyVStackView: View {
    // 10 SF Symbols (images ke jagah)
    let images = ["house", "heart", "star", "person", "bell", "car", "bicycle", "airplane", "flame", "gift"]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("VStack Example")
                    .font(.title)
                    .padding()

                // VStack: sab icons ek saath load hote hain
                VStack {
                    ForEach(images, id: \.self) { img in
                        Image(systemName: img)   // system icon
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)
                            .border(Color.blue, width: 2)
                    }
                }
            }

            Divider().padding()

            VStack(spacing: 20) {
                Text("LazyVStack Example")
                    .font(.title)
                    .padding()

                // LazyVStack: sirf visible icons load hote hain
                LazyVStack {
                    ForEach(images, id: \.self) { img in
                        Image(systemName: img)   // system icon
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)
                            .border(Color.green, width: 2)
                    }
                }
            }
        }
    }
}

#Preview {
    VStackVSLazyVStackView()
}
