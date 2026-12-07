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
}
