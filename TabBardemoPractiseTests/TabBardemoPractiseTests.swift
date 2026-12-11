//
//  TabBardemoPractiseTests.swift
//  TabBardemoPractiseTests
//
//  Created by Harish Upadhyay on 08/12/26.
//

import XCTest
@testable import TabBardemoPractise

final class TabBardemoPractiseTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
        // XCTest Documentation
        // https://developer.apple.com/documentation/xctest
    }

    @MainActor
    func testTogglingSongAddsItToFavourites() {
        let viewModel = SongVM(delegate: networkManager())
        let song = makeSong(id: 1)

        viewModel.toggleFavourite(song)

        XCTAssertTrue(viewModel.isFavourite(song))
        XCTAssertEqual(viewModel.favouriteSongs.map(\.id), [song.id])
    }

    @MainActor
    func testTogglingFavouriteSongRemovesOnlyThatSong() {
        let viewModel = SongVM(delegate: networkManager())
        let firstSong = makeSong(id: 1)
        let secondSong = makeSong(id: 2)

        viewModel.toggleFavourite(firstSong)
        viewModel.toggleFavourite(secondSong)
        viewModel.toggleFavourite(firstSong)

        XCTAssertFalse(viewModel.isFavourite(firstSong))
        XCTAssertTrue(viewModel.isFavourite(secondSong))
        XCTAssertEqual(viewModel.favouriteSongs.map(\.id), [secondSong.id])
    }

    private func makeSong(id: Int) -> Song {
        Song(id: id, title: "Song \(id)", url: "", thumbnailUrl: "")
    }
    

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
