//
//  ContentView.swift
//  Sidemenu
//
//  Created by Jonathan Gonzalez on 01/12/25.
//

import SwiftUI

struct ContentView: View {
    
    // Estado del sidebar y de la pestaña seleccionada
    @State private var showMenu = false
    @State private var selectedTab = 0   // 0 = Home, 1 = Dashboard, 2 = Usuario
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                // Contenido principal con pestañas
                TabView(selection: $selectedTab) {
                    
                    Text("Home")
                        .tag(0)
                        .tabItem {
                            Label("Inicio", systemImage: "house")
                        }
                    
                    Text("Dashboard")
                        .tag(1)
                        .tabItem {
                            Label("Dashboard", systemImage: "chart.bar")
                        }
                    
                    Text("Usuario")
                        .tag(2)
                        .tabItem {
                            Label("Usuario", systemImage: "person")
                        }
                }
                
                // Sidebar
                if showMenu {
                    SideMenuView(isShowing: $showMenu,
                                 selectedTab: $selectedTab)
                        .transition(.move(edge: .leading))
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        withAnimation {
                            showMenu.toggle()
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .imageScale(.large)
                            .foregroundColor(.white)
                    }
                }
            }
            .toolbarBackground(Color("PrimaryColor"), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .navigationTitle("Osiris App")
        }
    }
}

#Preview {
    ContentView()
}
