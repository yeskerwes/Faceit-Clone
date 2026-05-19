//
//  FaceitTests.swift
//  FaceitTests
//
//  Created by Bakdaulet Yeskermes on 19.04.2026.
//

import XCTest
@testable import Faceit

final class FaceitTests: XCTestCase {
    
    func testLevelImageName() {
        XCTAssertEqual(FaceitLogic.levelImageName(for: 1), "lvl1")
        XCTAssertEqual(FaceitLogic.levelImageName(for: 2), "lvl2")
        XCTAssertEqual(FaceitLogic.levelImageName(for: 5), "lvl5")
        XCTAssertEqual(FaceitLogic.levelImageName(for: 8), "lvl8")
        XCTAssertEqual(FaceitLogic.levelImageName(for: 10), "lvl")
    }
    
    func testCalculateWinRate() {
        XCTAssertEqual(FaceitLogic.calculateWinRate(wins: 6, losses: 4), 60)
        XCTAssertEqual(FaceitLogic.calculateWinRate(wins: 0, losses: 0), 0)
        XCTAssertEqual(FaceitLogic.calculateWinRate(wins: 17, losses: 13), 56)
    }
    
    func testCalculateEloProgress() {
        XCTAssertEqual(FaceitLogic.calculateEloProgress(current: 2043, minElo: 1850, maxElo: 2043), 1.0, accuracy: 0.001)
        XCTAssertEqual(FaceitLogic.calculateEloProgress(current: 1850, minElo: 1850, maxElo: 2043), 0.0, accuracy: 0.001)
        XCTAssertEqual(FaceitLogic.calculateEloProgress(current: 1946, minElo: 1850, maxElo: 2043), 0.497, accuracy: 0.01)
    }
    
    func testEloChangeText() {
        XCTAssertEqual(FaceitLogic.eloChangeText(25), "+25")
        XCTAssertEqual(FaceitLogic.eloChangeText(-25), "-25")
        XCTAssertEqual(FaceitLogic.eloChangeText(0), "+0")
    }
}
