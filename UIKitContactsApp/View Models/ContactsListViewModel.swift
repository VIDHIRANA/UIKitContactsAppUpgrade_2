//
//  ContactsListViewModel.swift
//  UIKitContactsApp
//
//  Created by Vidhi Rana on 02/01/26.
//

import Foundation

/*
 ViewModel owns both original and filtered data.
 This ensures a single source of truth and avoids UI bugs.
*/


final class ContactsListViewModel {

    // MARK: - Properties
    
    // Using private(set) allows the VC to read but not modify the data directly
    private var allContacts: [Contact] = []
        private(set) var filteredContacts: [Contact] = []

        var numberOfContacts: Int {
            filteredContacts.count
        }

    // MARK: - Actions
    
    func loadContacts() {
        
        allContacts = [
            Contact(name: "Alice Johnson", phoneNumber: "(555) 123-4567"),
            Contact(name: "Bob Smith", phoneNumber: "(555) 987-6543"),
            Contact(name: "Charlie Brown", phoneNumber: "(555) 555-5555"),
            Contact(name: "Diana Prince", phoneNumber: "(555) 111-2222"),
            Contact(name: "Evan Wright", phoneNumber: "(555) 333-4444"),
            Contact(name: "Fiona Gallagher", phoneNumber: "(555) 777-8888"),
            Contact(name: "George Martin", phoneNumber: "(555) 999-0000")
        ]
        filteredContacts = allContacts
    }

    // Factory method to create Cell ViewModels
    func filterContacts(with query: String) {
            guard !query.isEmpty else {
                filteredContacts = allContacts
                return
            }

            filteredContacts = allContacts.filter {
                $0.name.lowercased().contains(query.lowercased())
            }
        }

        func cellViewModel(at index: Int) -> ContactCellViewModel {
            ContactCellViewModel(contact: filteredContacts[index])
        }

        func contact(at index: Int) -> Contact {
            filteredContacts[index]
        }
    
}
