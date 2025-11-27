//
//  SplashScreen.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 18/09/25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity = 1.0   // fade ke liye
    
    var body: some View {
        ZStack {
            if isActive {
                ContentView() // Splash ke baad main content
            } else {
                Image("premanancMaharajImg")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(opacity)
                    .task {
                        // Image ko dikhne do 3 sec tak
                        try? await Task.sleep(nanoseconds: 3_000_000_000)
                        
                        // Ab fade out start karo 2 sec me
                        withAnimation(.easeInOut(duration: 2)) {
                            opacity = 0.0
                        }
                        
                        // Fade khatam hone tak wait karo
                        try? await Task.sleep(nanoseconds: 2_000_000_000)
                        
                        // Ab main content show karo
                        isActive = true
                    }
            }
        }
    }
}

struct ContentView: View {
    var body: some View {
        Text("Welcome to Main App!")
            .font(.largeTitle)
            .bold()
    }
}
