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
            ScrollView {
                VStack(spacing: 0) {

                    ZStack {
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 220)

                        VStack(spacing: 12) {
                            Image(systemName: "person.3.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                            Text("Profile Manager")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Text("Powered by Core Data")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    .cornerRadius(20)
                    .padding(.horizontal)
                    .padding(.top, 20)

                   
                    VStack(spacing: 16) {

                        
                        NavigationLink(destination: FormView()) {
                            HStack {
                                Image(systemName: "person.crop.circle.badge.plus")
                                    .font(.title2)
                                VStack(alignment: .leading) {
                                    Text("Add New Profile")
                                        .font(.headline)
                                    Text("Fill in the form to save a profile")
                                        .font(.caption)
                                        .opacity(0.85)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .foregroundColor(.white)
                            .padding()
                            .background(
                                LinearGradient(colors: [.blue, .cyan],
                                    startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(14)
                            .shadow(color: .blue.opacity(0.3), radius: 6, x: 0, y: 4)
                        }

                        
                        NavigationLink(destination: RecordsListView()) {
                            HStack {
                                Image(systemName: "list.bullet.rectangle.portrait")
                                    .font(.title2)
                                VStack(alignment: .leading) {
                                    Text("View All Profiles")
                                        .font(.headline)
                                    Text("Browse and delete saved profiles")
                                        .font(.caption)
                                        .opacity(0.85)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .foregroundColor(.white)
                            .padding()
                            .background(
                                LinearGradient(colors: [.green, .teal],
                                    startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(14)
                            .shadow(color: .green.opacity(0.3), radius: 6, x: 0, y: 4)
                        }
                    }
                    .padding()

                    Spacer()

                    Text("Assignment 1 Core Data App by Amninder")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .padding(.bottom, 20)
                }
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}


#Preview {
    ContentView()
}
