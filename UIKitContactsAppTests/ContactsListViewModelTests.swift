//
//  ContactsListViewModelTests.swift
//  UIKitContactsApp
//
//  Created by Vidhi Rana on 02/01/26.
//
/*
 ViewModel tests do not require UIKit.
 This makes tests fast, reliable, and CI-friendly.
*/

import XCTest
@testable import UIKitContactsApp

final class ContactsListViewModelTests: XCTestCase {

    private var viewModel: ContactsListViewModel!

    override func setUp() {
        super.setUp()
        viewModel = ContactsListViewModel()
        viewModel.loadContacts()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func testInitialContactsCount() {
        XCTAssertEqual(viewModel.numberOfContacts, 7)
    }

    func testFilteringWithValidQuery() {
        viewModel.filterContacts(with: "a")
        XCTAssertTrue(viewModel.numberOfContacts > 0)
    }

    func testFilteringWithEmptyQueryResetsList() {
        viewModel.filterContacts(with: "")
        XCTAssertEqual(viewModel.numberOfContacts, 7)
    }

    func testContactAtIndex() {
        let contact = viewModel.contact(at: 0)
        XCTAssertEqual(contact.name, "Alice")
    }
}
