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
   
   @State private var name: String    = ""
   @State private var address: String = ""
   @State private var email: String   = ""
   @State private var age: Int16      = 18
   
   let avatarOptions: [(label: String, image: String)] = [
       ("Adventurer",  "avatar1"),
       ("Explorer",    "avatar2"),
       ("Wanderer",    "avatar3")
   ]
   @State private var selectAvatar: String = "avatar1"
   
   @State private var showSubmitAlert: Bool = false
   @State private var showErrorAlert: Bool  = false
   @State private var errorMessage: String  = ""
   @State private var submittedName : String =  ""
   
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
           
           VStack{
               Spacer()
               
               Form {
                   
                   Section {
                       HStack {
                           Spacer()
                           VStack(spacing: 4) {
                               Image(systemName: "person.crop.circle.fill.badge.plus")
                                   .font(.system(size: 40))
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
                       .padding(.vertical, 4)
                   }
                   .listRowBackground(Color.white.opacity(0.95))
                   
                   
                   
                   Section(header:
                            Label("Personal Information", systemImage: "person.fill")
                    .foregroundColor(.blue)
                   ) {
                       HStack {
                           Image(systemName: "person").foregroundColor(.blue)
                           TextField("Full Name", text: $name)
                       }
                       HStack {
                           Image(systemName: "house").foregroundColor(.blue)
                           TextField("Address", text: $address)
                       }
                       HStack {
                           Image(systemName: "envelope").foregroundColor(.blue)
                           TextField("Email", text: $email)
                               .keyboardType(.emailAddress)
                               .autocapitalization(.none)
                       }
                       HStack {
                           Image(systemName: "calendar").foregroundColor(.blue)
                           Text("Age")
                           Spacer()
                           Stepper("\(age)", value: $age, in: 1...120)
                       }
                   }
                   .listRowBackground(Color.white.opacity(0.95))
                   
                   
                   Section(header:
                            Text("Choose Your Avatar")
                    .foregroundColor(.blue)
                   ) {
                       ForEach(avatarOptions, id: \.image) { option in
                           HStack {
                               Image(option.image)
                                   .resizable()
                                   .scaledToFit()
                                   .frame(width: 40, height: 40)
                                   .clipShape(Circle())
                               Text(option.label).font(.body)
                               Spacer()
                               if selectAvatar == option.image {
                                   Image(systemName: "checkmark.circle.fill")
                                       .foregroundColor(.green)
                               }
                           }
                           .contentShape(Rectangle())
                           .onTapGesture {
                               selectAvatar = option.image
                           }
                       }
                   }
                   .listRowBackground(Color.white.opacity(0.95))
                   
                   
                   Section {
                       Button(action: submitForm) {
                           HStack {
                               Spacer()
                               Label("Submit", systemImage: "checkmark.circle.fill")
                                   .font(.headline)
                                   .foregroundColor(.white)
                               Spacer()
                           }
                           .padding(.vertical, 4)
                           .background(Color.blue)
                           .cornerRadius(10)
                       }
                   }
                   .listRowBackground(Color.clear)
               }
               .scrollContentBackground(.hidden)
               .background(Color.clear)
           }
       }
    
       .alert("Submission Successful", isPresented: $showSubmitAlert) {
           Button("OK", role: .cancel) { }
       } message: {
           Text("Thank you \(submittedName) for your submission!")
       }
       
       
       .alert("Please Fix Errors", isPresented: $showErrorAlert) {
           Button("OK", role: .cancel) { }
       } message: {
           Text(errorMessage)
       }
   }
   
 
   private func submitForm() {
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
           submittedName = name
           showSubmitAlert = true
           clearForm()
       } catch {
           errorMessage = "Failed to save: \(error.localizedDescription)"
           showErrorAlert = true
       }
   }
   
   
   private func clearForm() {
       name         = ""
       address      = ""
       email        = ""
       age          = 18
       selectAvatar = "avatar1"
   }
}

#Preview {
   FormView()
       .environment(
           \.managedObjectContext,
           PersistenceController.shared.container.viewContext
       )
}
