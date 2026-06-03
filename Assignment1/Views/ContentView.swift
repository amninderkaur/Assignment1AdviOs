//
//  ContentView.swift
//  Assignment1
//
//  Created by Amninder Kaur on 2026-05-29.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Image("background")
                        .resizable()
                        .scaledToFill()
                        .frame(width: UIScreen.main.bounds.width,
                               height: UIScreen.main.bounds.height)
                        .clipped()
                        .ignoresSafeArea()
                        .opacity(0.15)
                
                VStack(spacing: 30) {
                    
                    Spacer()

                    Image(systemName: "person.3.fill")
                        .font(.system(size: 70))
                        .foregroundColor(.blue)
                        .padding(.top, 60)

                    Text("Profile Manager")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Core Data Assignment By Amninder")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Divider().padding(.horizontal, 40)

                    NavigationLink(destination: FormView()) {
                        HStack {
                            Image(systemName: "person.crop.circle.badge.plus")
                                .font(.title2)
                            Text("Add New Profile")
                                .font(.headline)
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                        .padding(.horizontal, 40)
                    }
                    NavigationLink(destination: RecordsListView()) {
                        HStack {
                            Image(systemName: "list.bullet.rectangle.portrait")
                                .font(.title2)
                            Text("View All Profiles")
                                .font(.headline)
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                        .padding(.horizontal, 40)
                    }
                    Spacer()
                }
            }
            .navigationViewStyle(StackNavigationViewStyle())
        }
    }
}

#Preview {
    ContentView()
        .environment(
            \.managedObjectContext,
            PersistenceController.shared.container.viewContext
        )
}
