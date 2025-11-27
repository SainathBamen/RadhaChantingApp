//
//  Welcom.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 18/09/25.
//

//import SwiftUI
//
//struct StartView: View {
//    @State private var showMainApp = false
//    
//    var body: some View {
//        if showMainApp {
//            ContentView2() // main app
//        } else {
//            VStack(spacing: 30) {
//                Text("🙏 Welcome 🙏")
//                    .font(.largeTitle)
//                    .bold()
//                
//                Text("Press here to start")
//                    .font(.title2)
//                
//                Button(action: {
//                    withAnimation(.easeInOut) {
//                        showMainApp = true
//                    }
//                }) {
//                    Text("▶️ Start")
//                        .font(.title)
//                        .padding()
//                        .frame(width: 200)
//                        .background(Color.blue)
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                        .shadow(radius: 5)
//                }
//            }
//            .padding()
//        }
//    }
//}
//
//struct ContentView2: View {
//    var body: some View {
//        Text("This is Main App 🎉")
//            .font(.largeTitle)
//            .bold()
//    }
//}
//
//#Preview{
//    StartView()
//}


import SwiftUI

struct HomeView: View {
    @State private var showStartPopup = true   // launch hote hi true
    
    var body: some View {
        ZStack {
            // Ye tumhara main app content
            ContentView2()
        }
        .fullScreenCover(isPresented: $showStartPopup) {
            VStack(spacing: 30) {
                Text("🙏 Welcome 🙏")
                    .font(.largeTitle)
                    .bold()
                
                Text("Press start to continue")
                    .font(.title2)
                
                Button(action: {
                    showStartPopup = false // popup band ho jaayega
                }) {
                    Text("▶️ Start")
                        .font(.title)
                        .padding()
                        .frame(width: 200)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 5)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white.ignoresSafeArea())
        }
    }
}

struct ContentView2: View {
    var body: some View {
        VStack {
            Text("This is Main App 🎉")
                .font(.largeTitle)
                .bold()
        }
    }
}

#Preview{
    HomeView()
}
