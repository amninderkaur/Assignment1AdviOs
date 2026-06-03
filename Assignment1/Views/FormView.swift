//
//  FormView.swift
//  Assignment1
//
//  Created by Amninder Kaur on 2026-05-29.
//

import SwiftUI
import CoreData

struct FormView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @State private var name: String = ""
    @State private var address: String = ""
    @State private var email: String = ""
    @State private var age: Int16 = 18
    let avatarOptions: [(label: String, symbol: String)] = [
        ("Adventurer",  "person.circle.fill"),
        ("Explorer",    "person.crop.circle"),
        ("Wanderer",    "figure.wave.circle.fill")
    ]
    @State private var selectAvatar: String = "person.circle.fill"
    
    @State private var showSubmitAlert: Bool  = false
    @State private var showErrorAlert: Bool   = false
    @State private var errorMessage: String   = ""

    var body: some View {
        Form{
            Section {
                
                HStack {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "person.crop.circle.fill.badge.plus")
                            .font(.system(size: 50))
                            .foregroundColor(.blue)
                        Text("New Profile")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text("Fill in all fields below")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding(.vertical, 10)
            }
            Section(header:
                Label("Personal Information", systemImage: "person.fill")
                    .foregroundColor(.blue)
            ) {
                
                
                HStack{
                    Image(systemName: "person")
                        .foregroundColor(.blue)
                    TextField("Full Name", text: $name)
                }
                HStack {
                    Image(systemName: "house")
                        .foregroundColor(.blue)
                    TextField("Address", text: $address)
                }
                HStack {
                    Image(systemName: "envelope")
                        .foregroundColor(.blue)
                    TextField("Email", text: $email)
                }
                HStack {
                    Image(systemName: "calendar")
                        .foregroundColor(.blue)
                    Text("Age")
                    Spacer()
                    Stepper("\(age)", value: $age, in: 1...120)
                }
            }
                Section(header: Text("Choose Your Avatar")) {
                    ForEach(avatarOptions, id: \.symbol) {
                        option in
                        HStack {
                            Image(systemName: option.symbol)
                                .font(.system(size: 36))
                                .foregroundColor(.blue)
                                .frame(width: 50)
                            Text(option.label).font(.body)
                            Spacer()
                            
                            if selectAvatar == option.symbol {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                            }
                        }.contentShape(Rectangle())
                            .onTapGesture{
                                selectAvatar = option.symbol
                            }
                    }
                }
            
            Section {
                Button(action: submitForm){
                    HStack {
                        Spacer()
                        Label("Submit", systemImage: "checkmark.circle.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .cornerRadius(10)
                }
                .listRowBackground(Color.clear)
            }
        }
            .navigationTitle("Add Profile")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Submission Successfull", isPresented: $showSubmitAlert){
                Button("Ok", role: .cancel){}
            } message:{
                Text("Thank you \(name) for your submission!")
            }
            .alert("Please Fix Errors", isPresented: $showErrorAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                    Text(errorMessage)
                }
            
    }
    private func submitForm(){
        guard !name.isEmpty else {
            errorMessage = "Name cannot be empty."
            showErrorAlert = true
            return
        }
        guard !address.isEmpty else {
            errorMessage = "Address cannot be empty."
            showErrorAlert = true
            return
        }
        guard !email.isEmpty else {
            errorMessage = "Email cannot be empty."
            showErrorAlert = true
            return
        }
        
        let newPerson = Person(context: viewContext)
                newPerson.id      = UUID()
                newPerson.name    = name
                newPerson.address = address
                newPerson.email   = email
                newPerson.age     = Int16(age)
                newPerson.avatar  = selectAvatar
        do {
            try viewContext.save()
            showSubmitAlert = true
            clearForm()
        } catch {
            errorMessage = "Failed to save: \(error.localizedDescription)"
            showErrorAlert = true
        }
    }
   
    
    private func clearForm() {
        name           = ""
        address        = ""
        email          = ""
        age            = 18
        selectAvatar = "person.circle.fill"
    }
}

#Preview {
    FormView()
        .environment(\.managedObjectContext,
                      PersistenceController.shared.container.viewContext)
}
