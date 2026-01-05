//
//  QuickAndNimbleTest.swift
//  QuickAndNimbleTest
//
//  Created by Satyabrata Rath on 26/07/25.
//

import Quick
import Nimble
@testable import QuickAndNimble
import Foundation

class MockAPIService: APIService {
    var shouldReturnError = false
    
    func fetchData(completion: @escaping (Result<String, Error>) -> Void) {
        if shouldReturnError {
            completion(.failure(NSError(domain: "Test", code: 123, userInfo: nil)))
        } else {
            completion(.success("Mocked API response"))
        }
    }
}

class ViewControllerSpec: QuickSpec {
    override func spec() {
        describe("ViewController") {
            var viewController: ViewController!
            var mockService: MockAPIService!

            beforeEach {
                mockService = MockAPIService()
                viewController = ViewController(apiService: mockService)
            }

            context("when API call succeeds") {
                it("should handle the success properly") {
                    waitUntil { done in
                        mockService.fetchData { result in
                            switch result {
                            case .success(let data):
                                expect(data).to(equal("Mocked API response"))
                            default:
                                fail("Expected success")
                            }
                            done()
                        }
                    }
                }
            }

            context("when API call fails") {
                it("should handle the error properly") {
                    mockService.shouldReturnError = true
                    waitUntil { done in
                        mockService.fetchData { result in
                            switch result {
                            case .failure(let error as NSError):
                                expect(error.code).to(equal(123))
                            default:
                                fail("Expected failure")
                            }
                            done()
                        }
                    }
                }
            }
        }
    }
}

