//
//  AddPersonView.swift
//  Dongi
//
//  Created by FaNik on 2025-12-31.
//

import SwiftUI

struct AddPersonView: View {
    @Environment(\.dismiss) var dismiss

    @State private var name: String = ""
    @State private var amountPaid: String = ""

    let onSave: (Person) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Payment Information") {
                    TextField("Name", text: $name)

                    TextField("Amount Paid", text: $amountPaid)
                        .keyboardType(.decimalPad)
                        
                }
            }
            .navigationTitle("Add Person")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard
                            !name.isEmpty,
                            let amount = Double(amountPaid)
                        else { return }

                        let newPerson = Person(name: name, amount: amount)
                        onSave(newPerson)
                        dismiss()
                    }
                }

                }
            }
        }
}


#Preview {
    NavigationStack {
        AddPersonView { person in
            print(person)
        }
    }
}

