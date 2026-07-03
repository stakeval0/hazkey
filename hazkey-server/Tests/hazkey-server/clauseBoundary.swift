import XCTest

@testable import hazkeyServer

final class ClauseBoundaryTests: XCTestCase {
  func testWordBoundaryOffsetMovesRightToNextDelimiter() {
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "abc def", cursorPosition: 1, direction: 1),
      3)
  }

  func testWordBoundaryOffsetMovesLeftToPreviousDelimiter() {
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "abc def", cursorPosition: 7, direction: -1),
      -3)
  }

  func testWordBoundaryOffsetTreatsJapanesePunctuationAndParticlesAsDelimiters() {
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "これは、てすと", cursorPosition: 1, direction: 1),
      3)
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "これは、てすと", cursorPosition: 4, direction: 1),
      1)
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "これをためす", cursorPosition: 1, direction: 1),
      3)
  }

  func testWordBoundaryOffsetClampsWhenNoDelimiterExists() {
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "abcdef", cursorPosition: 2, direction: 1),
      4)
    XCTAssertEqual(
      HazkeyServerState.wordBoundaryOffset(text: "abcdef", cursorPosition: 4, direction: -1),
      -3)
  }
}
