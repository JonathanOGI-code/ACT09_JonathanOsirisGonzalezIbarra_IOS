//
//  SideMenuLibrary.swift
//  ACT09_JonathanOsirisGonzalezIbarra
//
//  Created by Jonathan Gonzalez on 01/12/25.


import SwiftUI

/// Modelo simple para representar opciones del menú
enum LibraryMenuOption: Int, CaseIterable, Identifiable {
    case home
    case dashboard
    case usuario
    
    var id: Int { rawValue }
    
    var title: String {
        switch self {
        case .home: return "Inicio"
        case .dashboard: return "Dashboard"
        case .usuario: return "Usuario"
        }
    }
    
    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .dashboard: return "chart.bar.fill"
        case .usuario: return "person.fill"
        }
    }
}

/// Vista del menú lateral que funciona como librería
struct SimpleSideMenu: View {
    
    @Binding var isShowing: Bool          // Controla si el menú está visible
    @Binding var selectedTab: Int         // Controla el tab seleccionado
    
    var body: some View {
        ZStack(alignment: .leading) {
            
            // Fondo oscuro para cerrar el menú al tocar afuera
            if isShowing {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeInOut) {
                            isShowing = false
                        }
                    }
            }
            
            // Contenido del menú lateral
            VStack(alignment: .leading, spacing: 20) {
                
                // Información del usuario simulada como librería
                HStack(spacing: 12) {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 50, height: 50)
                        .foregroundColor(Color("PrimaryColor"))
                    
                    VStack(alignment: .leading) {
                        Text("Jonathan Osiris")
                            .font(.headline)
                        Text("osiris@example.com")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.top, 40)
                
                Divider().padding(.vertical, 10)
                
                // Opciones del menú estilo SideMenu
                ForEach(LibraryMenuOption.allCases) { option in
                    Button {
                        withAnimation(.easeInOut) {
                            selectedTab = option.rawValue
                            isShowing = false
                        }
                    } label: {
                        HStack {
                            Image(systemName: option.icon)
                                .frame(width: 24)
                            Text(option.title)
                                .font(.system(size: 18))
                        }
                        .foregroundColor(.primary)
                        .padding(.vertical, 8)
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .frame(width: 260)
            .frame(maxHeight: .infinity)
            .background(Color(.systemGray6))
            .offset(x: isShowing ? 0 : -260)
            .animation(.easeInOut(duration: 0.25), value: isShowing)
        }
    }
}
