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
        ZStack {
            Image("background")
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width,
                       height: UIScreen.main.bounds.height)
                .clipped()
                .ignoresSafeArea()
                .opacity(0.15)
            
                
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
                                    Image(person.avatar ?? "avatar1")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 45, height: 45)
                                        .clipShape(Circle())
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(person.name ?? "Unknown")
                                            .font(.headline)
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
                                .padding(.vertical, 4)
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        deletedPersonName = person.name ?? "Unknown"
                                        viewContext.delete(person)
                                        do {
                                            try viewContext.save()
                                            showDeleteAlert = true
                                        } catch {
                                            print("Delete failed: \(error.localizedDescription)")
                                        }
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                    .tint(.red)
                                }
                            }
                        
                    }
                        .padding(.top, 30)
                        .scrollContentBackground(.hidden)
                }
            }
            .navigationBarTitle("Record Page", displayMode: .inline)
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
    }
}

#Preview {
    RecordsListView()
        .environment(
            \.managedObjectContext,
            PersistenceController.shared.container.viewContext
        )
}
