//
//  UnitTestingAPISwiftWithOutDITests.swift
//  UnitTestingAPISwiftWithOutDITests
//
//  Created by Satyabrata Rath on 25/07/25.
//

import XCTest
@testable import UnitTestingAPISwiftWithOutDI

class MockNetworkService: NetworkService {
    override func fetchData(completion: @escaping (Result<String, Error>) -> Void) {
        completion(.success("{\"title\": \"Mock response\"}"))
    }
}

final class ViewControllerTests: XCTestCase {
    func testFetchDataWithMock() {
        let vc = ViewController()
        vc.networkService = MockNetworkService()
        
        let expectation = XCTestExpectation(description: "Mock fetch")
        
        vc.networkService.fetchData { result in
            switch result {
            case .success(let data):
                XCTAssertEqual(data, "{\"title\": \"Mock response\"}")
            case .failure:
                XCTFail("Expected success")
            }
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 2.0)
    }
}
