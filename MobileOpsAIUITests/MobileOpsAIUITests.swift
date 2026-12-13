//
//  MobileOpsAIUITests.swift
//  MobileOpsAIUITests
//
//  Created by ANUJ KUMAR CHOUBEY on 02/12/26.
//

import XCTest

final class MobileOpsAIUITests: XCTestCase {

    @MainActor
    func testApplicationLaunches() throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.tabBars.firstMatch.exists)
    }

    @MainActor
    func testAllTabsAreAvailable() throws {
        let app = XCUIApplication()
        app.launch()

        // Wait for the tab bar to appear
        let tabBar = app.tabBars.firstMatch
        let exists = tabBar.waitForExistence(timeout: 5)
        XCTAssertTrue(exists, "Tab bar did not appear")

        // Assert that each expected tab button exists
        XCTAssertTrue(tabBar.buttons["Dashboard"].waitForExistence(timeout: 2), "Dashboard tab not found")
        XCTAssertTrue(tabBar.buttons["Assistant"].waitForExistence(timeout: 2), "Assistant tab not found")
        XCTAssertTrue(tabBar.buttons["API Debugger"].waitForExistence(timeout: 2), "API Debugger tab not found")
        XCTAssertTrue(tabBar.buttons["Incidents"].waitForExistence(timeout: 2), "Incidents tab not found")
    }
    
    func testTabNavigation() {
        let app = XCUIApplication()
        app.launch()

        let tabBar = app.tabBars.firstMatch
        XCTAssertTrue(tabBar.waitForExistence(timeout: 5), "Tab bar did not appear")
        
        tabBar.buttons["Assistant"].tap()
        XCTAssertTrue(app.navigationBars["Assistant"].waitForExistence(timeout: 2))
        
        tabBar.buttons["API Debugger"].tap()
        XCTAssertTrue(app.navigationBars["API Debugger"].waitForExistence(timeout: 2))
        
        tabBar.buttons["Incidents"].tap()
        XCTAssertTrue(app.navigationBars["Incidents"].waitForExistence(timeout: 2))
        
        tabBar.buttons["Dashboard"].tap()
        XCTAssertTrue(app.navigationBars["Dashboard"].waitForExistence(timeout: 2))
    }
    
    func testAssistantNavigation() {
        let app = XCUIApplication()
        app.launch()
        app.tabBars.buttons["Assistant"].tap()
        app.buttons["Start Investigation"].tap()
        XCTAssertTrue(app.navigationBars["Investigation"].exists)
    }
    
    func testAPIDebuggerNavigation() {
        let app = XCUIApplication()
        app.launch()
        app.tabBars.buttons["API Debugger"].tap()
        app.buttons["Create API Request"].tap()
        XCTAssertTrue(app.navigationBars["Request Details"].exists)
    }
    
    func testIncidentNavigation() {
        let app = XCUIApplication()
        app.launch()
        app.tabBars.buttons["Incidents"].tap()
        app.buttons["View Sample Incident"].tap()
        XCTAssertTrue(app.navigationBars["Incident Details"].exists)
    }
    
    // HTTP method, URL, headers, body and Send controls are visible
    @MainActor
    func testAPIDebuggerRequestEditorIsDisplayed() {
        let app = XCUIApplication()
        app.launch()
        app.tabBars.buttons["API Debugger"].tap()
        
        XCTAssertTrue(app.textFields["apiDebugger.urlField"].waitForExistence(timeout: 5), "Request URL field should be visible")
        
        XCTAssertTrue(app.buttons["apiDebugger.sendButton"].exists, "Send button should be visible")
        
        XCTAssertTrue(app.textViews["apiDebugger.headersField"].exists, "Headers editor should be visible")
        
        XCTAssertTrue(app.textViews["apiDebugger.bodyField"].exists, "Request body editor should be visible")
    }
    
    // A GET request can be submitted and its response displayed
    @MainActor
    func testAPIDebuggerCanExecuteGETRequest() {
        let app = XCUIApplication()
        app.launch()
        
        app.tabBars.buttons["API Debugger"].tap()
        
        let urlField = app.textFields["apiDebugger.urlField"]
        XCTAssertTrue(urlField.waitForExistence(timeout: 5))
        
        urlField.tap()
        urlField.press(forDuration: 1.0)
        
        //Replace the url with a pridictable GET endpoints.
        if app.menuItems["Select All"].waitForExistence(timeout: 2) {
            app.menuItems["Select All"].tap()
        }
        
        urlField.typeText("https://jsonplaceholder.typicode.com/todos/1")
        app.buttons["apiDebugger.sendButton"].tap()
        
        let responseStatus = app.staticTexts["apiDebugger.responseStatus"]
        
        XCTAssertTrue(responseStatus.waitForExistence(timeout: 15), "Response status should appear after executing the request")
        
        XCTAssertTrue(responseStatus.label.contains("200"), "Expected HTTP 200 response")
    }
    
    @MainActor
    func testAPIDebuggerShowsResponseBody() {
        let app = XCUIApplication()
        app.launch()
        
        app.tabBars.buttons["API Debugger"].tap()
        
        let sendButton = app.buttons["apiDebugger.sendButton"]
        XCTAssertTrue(sendButton.waitForExistence(timeout: 5))
        sendButton.tap()
        
        let responseStatus = app.staticTexts["apiDebuger.responseStatus"]
        
        XCTAssertTrue(responseStatus.waitForExistence(timeout: 15), "Response status should be displayed")
        
        let responseBody = app.staticTexts["apiDebugger.responseBody"]
        
        XCTAssertTrue(responseBody.waitForExistence(timeout: 5), "Response body should be displayed")
    }
    
    
    // User can select another HTTP method
    @MainActor
    func testAPIDebuggerCanChangeHTTPMethod() {
        let app = XCUIApplication()
        app.launch()
        
        app.tabBars.buttons["API Debugger"].tap()
        
        let methodPicker = app.buttons["apiDebugger.methodPicker"]
        
        XCTAssertTrue(methodPicker.waitForExistence(timeout: 5), "HTTP method picker should be visible")
        
        methodPicker.tap()
        
        XCTAssertTrue(app.buttons["POST"].waitForExistence(timeout: 3))
        app.buttons["POST"].tap()
        
        XCTAssertTrue(methodPicker.label.contains("POST"), "Selected HTTP method should be POST")
    }
}
