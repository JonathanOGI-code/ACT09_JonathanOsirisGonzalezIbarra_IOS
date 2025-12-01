//
//  SideMenuView.swift
//  ACT09_JonathanOsirisGonzalezIbarra
//
//  Created by Jonathan Gonzalez on 01/12/25.
//

import SwiftUI

// Enum del sidebar – ÚNICA definición en todo el proyecto
enum SideMenuOptionModel: Int, CaseIterable, Identifiable {
    case home
    case dashboard
    case usuario

    var id: Int { self.rawValue }
}

struct SideMenuView: View {
    @Binding var isShowing: Bool       // Controla si el menú está visible
    @Binding var selectedTab: Int      // Controla la pestaña seleccionada (0,1,2)

    // Variables que pide el markdown
    @State private var selectedOption: SideMenuOptionModel?
    @State private var darkMode = false

    var body: some View {
        ZStack(alignment: .leading) {

            // Fondo oscuro semitransparente
            if isShowing {
                Color.black
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            isShowing = false
                        }
                    }
            }

            // Contenido del menú
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 24) {

                    // HEADER: icono, nombre y correo
                    HStack(alignment: .center, spacing: 12) {
                        Image("userIcon") // Pon esta imagen en Assets.xcassets
                            .resizable()
                            .scaledToFill()
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                            .overlay(
                                Circle().stroke(Color.blue, lineWidth: 2)
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Jonathan Osiris González Ibarra")
                                .font(.headline)

                            Text("jonathan.osiris@example.com")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                    }
                    .padding(.top, 40)

                    Divider()

                    // OPCIONES DEL MENÚ
                    VStack(alignment: .leading, spacing: 16) {
                        Button {
                            withAnimation {
                                selectedTab = 0
                                selectedOption = .home
                                isShowing = false
                            }
                        } label: {
                            Label("Home", systemImage: "house")
                                .font(.system(size: 18, weight: .medium))
                        }

                        Button {
                            withAnimation {
                                selectedTab = 1
                                selectedOption = .dashboard
                                isShowing = false
                            }
                        } label: {
                            Label("Dashboard", systemImage: "speedometer")
                                .font(.system(size: 18, weight: .medium))
                        }

                        Button {
                            withAnimation {
                                selectedTab = 2
                                selectedOption = .usuario
                                isShowing = false
                            }
                        } label: {
                            Label("Usuario", systemImage: "person")
                                .font(.system(size: 18, weight: .medium))
                        }
                    }
                    .foregroundColor(.primary)

                    Spacer()

                    // Toggle de modo oscuro (solo “dummy”, cumple el markdown)
                    Toggle(isOn: $darkMode) {
                        Label("Modo oscuro", systemImage: darkMode ? "moon.fill" : "sun.max.fill")
                    }
                    .padding(.bottom, 24)
                }
                .padding(.horizontal, 16)
                .frame(width: 270, alignment: .leading)
                .frame(maxHeight: .infinity)
                .background(Color(.systemBackground))
                .offset(x: isShowing ? 0 : -270)
                .shadow(radius: 5)

                Spacer()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isShowing)
    }
}

#Preview {
    SideMenuView(isShowing: .constant(true), selectedTab: .constant(0))
}
