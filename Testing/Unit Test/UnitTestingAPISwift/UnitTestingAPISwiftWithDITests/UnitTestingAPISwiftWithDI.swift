//
//  UnitTestingAPISwiftTests.swift
//  UnitTestingAPISwiftTests
//
//  Created by Satyabrata Rath on 01/03/25.
//

import XCTest

@testable import UnitTestingAPISwiftWithDI

final class UnitTestingAPISwiftWithDI: XCTestCase {

    var mockService: MockAPIService!
       
       override func setUp() {
           super.setUp()
           mockService = MockAPIService()
       }
       
       override func tearDown() {
           mockService = nil
           super.tearDown()
       }
       
       func testFetchDataSuccess() {
           mockService.shouldReturnError = false
           
           let expectation = self.expectation(description: "Success Response")
           
           mockService.fetchData { result in
               switch result {
               case .success(let data):
                   XCTAssertNotNil(data)
                   XCTAssertEqual(data, "{\"title\": \"Mocked API Response\"}")
               case .failure:
                   XCTFail("Expected success, but got failure")
               }
               expectation.fulfill()
           }
           
           waitForExpectations(timeout: 2, handler: nil)
       }
       
       func testFetchDataFailure() {
           mockService.shouldReturnError = true
           
           let expectation = self.expectation(description: "Failure Response")
           
           mockService.fetchData { result in
               switch result {
               case .success:
                   XCTFail("Expected failure, but got success")
               case .failure(let error):
                   XCTAssertNotNil(error)
               }
               expectation.fulfill()
           }
           
           waitForExpectations(timeout: 2, handler: nil)
       }

}


