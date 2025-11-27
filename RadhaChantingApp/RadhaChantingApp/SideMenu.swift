//
//  SideMenu.swift
//  RadhaChantingApp
//
//  Created by Sainath bamen on 18/09/25.
//

import SwiftUI

struct SideMenuView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 25) {
            
            // Profile Header
            HStack(spacing: 15) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 50, height: 50)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Sainath Bamen")
                        .font(.headline)
                        .bold()
                    Text("iOS Developer")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            .padding(.bottom, 40)
            
            // Menu Items
            MenuItem(title: "Home", icon: "house.fill")
            MenuItem(title: "Profile", icon: "person.fill")
            MenuItem(title: "Settings", icon: "gearshape.fill")
            MenuItem(title: "Logout", icon: "arrow.backward.square.fill")
            
            Spacer()
        }
        .padding(.top, 60)
        .padding(.horizontal, 20)
        .frame(maxWidth: 260, alignment: .leading)
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.white, Color.gray.opacity(0.1)]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .cornerRadius(20)
        .shadow(radius: 10)
        .edgesIgnoringSafeArea(.all)
    }
}

struct MenuItem: View {
    var title: String
    var icon: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            Text(title)
                .font(.title3)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 10)
        .background(Color.blue.opacity(0.05))
        .cornerRadius(10)
    }
}

struct HomeView2: View {
    @State private var showMenu = false
    
    var body: some View {
        ZStack {
            // Main Content
            NavigationView {
                VStack {
                    Text("Main App Screen 🎉")
                        .font(.largeTitle)
                        .bold()
                        .padding()
                    
                    Spacer()
                }
                .navigationBarTitle("Dashboard", displayMode: .inline)
                .navigationBarItems(leading: Button(action: {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        showMenu.toggle()
                    }
                }) {
                    Image(systemName: "line.3.horizontal")
                        .font(.title)
                        .foregroundColor(.blue)
                })
            }
            .offset(x: showMenu ? 260 : 0)
            .disabled(showMenu)
            
            // Side Menu
            if showMenu {
                HStack(spacing: 0) {
                    SideMenuView()
                        .transition(.move(edge: .leading))
                    Spacer()
                }
                .background(
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                showMenu = false
                            }
                        }
                )
            }
        }
    }
}

#Preview {
    HomeView2()
}
