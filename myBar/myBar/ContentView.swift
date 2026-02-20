//
//  ContentView.swift
//  myBar
//
//  Created by Jarrett Melnick on 2/16/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var showAddBottlePopup = false
    @State private var addBottleFormData = AddBottleFormData()
    
    var body: some View {
        Button("Register") { showAddBottlePopup = true }
            .sheet(isPresented: $showAddBottlePopup) {
                AddBottleForm(data: $addBottleFormData)
            }
    }
}

//TODO: Need to add all the form fields.
struct AddBottleFormData {
    var bottleName: String = ""
    var bottleType: String = ""
    var errorMessage: String = ""
}

//TODO: Seeing a bug where the toolbar is not showing the confirmation ant cancel buttons. Will need to correctß
struct AddBottleForm: View {
    @Binding var data: AddBottleFormData
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Add New Bottle") {
                    TextField("Bottle Name", text: $data.bottleName)
                        .autocorrectionDisabled(true)
                    TextField("Type", text: $data.bottleType)
                }
            }
            
            if !validateForm() {
                Text(data.errorMessage)
                    .foregroundStyle(Color.red)
                    .font(.caption)
            }
        }
        .navigationTitle(Text("Add Bottle"))
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { submit() }
            }
        }
    }
    
    private func validateForm() -> Bool {
        //TODO: Place validations in the form below
        if(data.bottleName.isEmpty) {
            return false
        }
        
        // All required fields are vailidated, return ture
        return true
    }
    
    private func submit() {
        if data.bottleName.isEmpty {
            data.errorMessage = "Please enter a name."
            return
        }
        
        data.errorMessage = ""
        dismiss()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Bottle.self, inMemory: true)
}
