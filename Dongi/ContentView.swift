//
//  ContentView.swift
//  Dongi
//
//  Created by FaNik on 2025-12-18.
//

import SwiftUI

struct Person {
    let name: String
    let amount: Double
}

struct PersonBalance {
    let name: String
    let balance: Double
}

struct ContentView: View {
    
    @State private var people: [Person] = [
        Person(name: "Ali", amount: 120),
        Person(name: "Sara", amount: 60),
        Person(name: "Reza", amount: 0)
    ]
    
    
    var totalAmount: Double {
        people.reduce(0) {$0 + $1.amount}
    }
    
    var sharePerPerson: Double {
        guard people.count > 0 else { return 0 }
        return totalAmount / Double(people.count)
        
    }
    
    var balances: [PersonBalance] {
        people.map { person in
            PersonBalance(
                name: person.name,
                balance: person.amount - sharePerPerson
            )
        }
    }
    
    func calculateTransactions() -> [String] {
        var debtors = balances.filter { $0.balance < 0 }
        var creditors = balances.filter { $0.balance > 0 }

        var transactions: [String] = []

        var i = 0
        var j = 0

        while i < debtors.count && j < creditors.count {
            let debtor = debtors[i]
            let creditor = creditors[j]

            let amount = min(-debtor.balance, creditor.balance)

            transactions.append(
                "\(debtor.name) باید \(Int(amount)) به \(creditor.name) بده"
            )

            debtors[i] = PersonBalance(
                name: debtor.name,
                balance: debtor.balance + amount
            )

            creditors[j] = PersonBalance(
                name: creditor.name,
                balance: creditor.balance - amount
            )

            if debtors[i].balance == 0 { i += 1 }
            if creditors[j].balance == 0 { j += 1 }
        }

        return transactions
    }


    var body: some View {
        NavigationStack {
            Form {
                Section("People's List") {
                    ForEach(people.indices, id:\.self) { index in
                        let person = people[index]
                        
                        HStack {
                            Text(person.name)
                            Spacer()
                            Text(String(person.amount))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                
                Section("Nafari Mosavi") {
                    Text(String(sharePerPerson))
                }
                
                Section("Settlement") {
                    ForEach(calculateTransactions(), id: \.self) { text in
                        Text(text)
                    }
                }

            }
            .navigationTitle("Dongi")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink {
                            AddPersonView { newPerson in
                                people.append(newPerson)
                            }
                        } label: {
                            Text("Add")
                        }

                }
            }

        }
    }
}

#Preview {
    ContentView()
}
