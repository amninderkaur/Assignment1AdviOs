//
//  RecordsListView.swift
//  Assignment1
//
//  Created by Amninder Kaur on 2026-05-29.
//

import SwiftUI
import CoreData


struct RecordsListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
            sortDescriptors: [NSSortDescriptor(keyPath: \Person.name, ascending: true)],
            animation: .default
        )
        private var people: FetchedResults<Person>
    @State private var showDeleteAlert: Bool     = false
    @State private var deletedPersonName: String = ""

    
    var body: some View {
            Group {

                if people.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "tray")
                            .font(.system(size: 60))
                            .foregroundColor(.secondary)
                        Text("No Profiles Yet")
                            .font(.title2).fontWeight(.semibold)
                        Text("Add a profile using the form on the previous page.")
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else {
                    List {
                        ForEach(people) { person in
                            HStack(spacing: 14) {
                                ZStack {
                                    Circle()
                                        .fill(LinearGradient(
                                            colors: [.blue, .purple],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ))
                                        .frame(width: 55, height: 55)
                                    Image(systemName: person.avatar ?? "person.circle.fill")
                                        .font(.system(size: 26))
                                        .foregroundColor(.white)
                                }
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(person.name ?? "Unknown")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    Text(person.email ?? "")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                    Text(person.address ?? "")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                }
                                
                                Spacer()
                                
                                
                                Text("Age \(person.age)")
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.12))
                                    .cornerRadius(8)
                                    .foregroundColor(.blue)
                            }
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: deletePerson)
                        
                    }
                }
            }
            .navigationTitle("All Profiles")
            .navigationBarTitleDisplayMode(.inline)

            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
            }

            .alert("Profile Deleted", isPresented: $showDeleteAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("\(deletedPersonName)'s profile has been successfully deleted.")
            }
        }
    private func deletePerson(at offsets: IndexSet) {
            for index in offsets {
                let person = people[index]
                deletedPersonName = person.name ?? "Unknown"
                viewContext.delete(person)
            }

            do {
                try viewContext.save()
                showDeleteAlert = true
            } catch {
                print("Delete failed: \(error.localizedDescription)")
            }
        }
}

#Preview {
    RecordsListView()
}
