//
//  UnitTestingAPISwiftTesting.swift
//  UnitTestingAPISwiftTesting
//
//  Created by Satyabrata Rath on 26/07/25.
//

@testable import SwiftTestingExample
import Foundation
import Testing

struct APIClientMockTests {
    @Test
    func testFetchPostTitle_withMockedURLSession() async throws {
        let mockJSON = """
        {
            "userId": 1,
            "id": 1,
            "title": "Mock Post Title",
            "body": "This is the body."
        }
        """.data(using: .utf8)!

        // Configure the mock
        MockURLProtocol.stubResponseData = mockJSON

        // Create session with mocked protocol
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let mockSession = URLSession(configuration: config)

        // Test the APIClient
        let client = APIClient(session: mockSession)
        let title = try await client.fetchPostTitle()

        #expect(title == "Mock Post Title")
    }
}
