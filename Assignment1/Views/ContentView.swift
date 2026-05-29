//
//  ContentView.swift
//  Assignment1
//
//  Created by Amninder Kaur on 2026-05-29.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {

        NavigationStack {
            VStack(spacing: 30) {

                Image(systemName: "person.3.fill")
                    .font(.system(size: 70))
                    .foregroundColor(.blue)

                Text("Profile Manager")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Store and manage your profiles\nusing Core Data")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Divider().padding(.horizontal)

                NavigationLink(destination: FormView()) {
                    Label("Add New Profile", systemImage: "person.crop.circle.badge.plus")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }

            
                NavigationLink(destination: RecordsListView()) {
                    Label("View All Profiles", systemImage: "list.bullet.rectangle.portrait")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.top, 50)
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
