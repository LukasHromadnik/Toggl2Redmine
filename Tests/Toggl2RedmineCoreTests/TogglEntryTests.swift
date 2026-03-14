import Toggl2RedmineCore
import XCTest

final class TogglEntryTests: XCTestCase {
    func test_isValid_isCaseInsensitive() {
        XCTAssertFalse(TogglEntry.test(tags: ["SYNCHRONIZED"]).isValid)
        XCTAssertFalse(TogglEntry.test(tags: ["Synchronized"]).isValid)
        XCTAssertFalse(TogglEntry.test(tags: ["synchronized"]).isValid)
    }

    func test_comment_returnsNilWhenNoBrackets() {
        let entry = TogglEntry.test(description: "#1: Issue")
        XCTAssertNil(entry.comment)
    }

    func test_comment_extractsTextFromBrackets() {
        let entry = TogglEntry.test(description: "#1: Issue [some comment]")
        XCTAssertEqual(entry.comment, "some comment")
    }

    func test_comment_returnsEmptyStringForEmptyBrackets() {
        let entry = TogglEntry.test(description: "#1: Issue []")
        XCTAssertEqual(entry.comment, "")
    }

    func test_comment_greedyMatchesMultipleBrackets() {
        let entry = TogglEntry.test(description: "#1: Issue [a] [b]")
        XCTAssertEqual(entry.comment, "a] [b")
    }

    func test_comment_extractsFromIssueTitleWithBrackets() {
        let entry = TogglEntry.test(description: "#103117: [CDN] LIVE implementation")
        XCTAssertEqual(entry.issueID, 103117)
        XCTAssertNil(entry.comment)
        XCTAssertTrue(entry.isValid)
    }

    static var allTests = [
        ("test_isValid_isCaseInsensitive", test_isValid_isCaseInsensitive),
        ("test_comment_returnsNilWhenNoBrackets", test_comment_returnsNilWhenNoBrackets),
        ("test_comment_extractsTextFromBrackets", test_comment_extractsTextFromBrackets),
        ("test_comment_returnsEmptyStringForEmptyBrackets", test_comment_returnsEmptyStringForEmptyBrackets),
        ("test_comment_greedyMatchesMultipleBrackets", test_comment_greedyMatchesMultipleBrackets),
        ("test_comment_extractsFromIssueTitleWithBrackets", test_comment_extractsFromIssueTitleWithBrackets),
    ]
}
