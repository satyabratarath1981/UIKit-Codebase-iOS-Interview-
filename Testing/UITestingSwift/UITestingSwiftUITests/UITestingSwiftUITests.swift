//
//  UITestingSwiftUITests.swift
//  UITestingSwiftUITests
//
//  Created by Satyabrata Rath on 01/03/25.
//

import XCTest

final class UITestingSwiftUITests: XCTestCase {
    
    let app = XCUIApplication()
    
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app.launch()
    }
    
    func testSuccessfulLogin() {
        let usernameTextField = app.textFields["usernameTextField"]
        let passwordTextField = app.secureTextFields["passwordTextField"]
        let loginButton = app.buttons["loginButton"]
        
        usernameTextField.tap()
        usernameTextField.typeText("testUser")
        
        passwordTextField.tap()
        passwordTextField.typeText("password")
        
        loginButton.tap()
        
        let welcomeLabel = app.staticTexts["welcomeLabel"]
        XCTAssertTrue(welcomeLabel.exists)
    }
    
    func testFailedLogin() {
        let usernameTextField = app.textFields["usernameTextField"]
        let passwordTextField = app.secureTextFields["passwordTextField"]
        let loginButton = app.buttons["loginButton"]
        
        usernameTextField.tap()
        usernameTextField.typeText("wrongUser")
        
        passwordTextField.tap()
        passwordTextField.typeText("wrongPassword")
        
        loginButton.tap()
        
        let errorAlert = app.alerts["Error"]
        XCTAssertTrue(errorAlert.exists)
    }
}
