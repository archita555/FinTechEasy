//
//  FinTechEasyUITests.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import XCTest

final class FinovaBankUITests: XCTestCase {

    func testLoginNavigationAndLogout() {

        let app = XCUIApplication()
        app.launch()

        let username = app.textFields["usernameField"]
        let password = app.secureTextFields["passwordField"]

        XCTAssertTrue(username.waitForExistence(timeout: 5))

        username.tap()
        username.typeText("testuser")

        password.tap()
        password.typeText("Password123")

        app.buttons["loginButton"].tap()

        let homeTab = app.tabBars.buttons["Home"]
        XCTAssertTrue(homeTab.waitForExistence(timeout: 5))

        app.tabBars.buttons["Payments"].tap()
        app.tabBars.buttons["Profile"].tap()

        let logoutButton = app.buttons["Logout"]
        XCTAssertTrue(logoutButton.waitForExistence(timeout: 5))

        logoutButton.tap()

        XCTAssertTrue(username.waitForExistence(timeout: 5))
    }
}
