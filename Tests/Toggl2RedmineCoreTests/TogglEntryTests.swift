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

    func test_comment_matchesLastBrackets() {
        let entry = TogglEntry.test(description: "#1: Issue [a] [b]")
        XCTAssertEqual(entry.comment, "b")
    }

    func test_comment_returnsNilWhenBracketsNotAtEnd() {
        let entry = TogglEntry.test(description: "#103117: [CDN] LIVE implementation")
        XCTAssertEqual(entry.issueID, 103117)
        XCTAssertNil(entry.comment)
        XCTAssertTrue(entry.isValid)
    }

    func test_comment_extractsCommentFromIssueTitleWithBrackets() {
        let comment = UUID().uuidString
        let entry = TogglEntry.test(description: "#103117: [CDN] LIVE implementation [\(comment)]")
        XCTAssertEqual(entry.issueID, 103117)
        XCTAssertEqual(entry.comment, comment)
        XCTAssertTrue(entry.isValid)
    }

    func test_comment_ignoresTrailingWhitespace() {
        let entry = TogglEntry.test(description: "#1: Issue [comment]  ")
        XCTAssertEqual(entry.comment, "comment")
    }

    static var allTests = [
        ("test_isValid_isCaseInsensitive", test_isValid_isCaseInsensitive),
        ("test_comment_returnsNilWhenNoBrackets", test_comment_returnsNilWhenNoBrackets),
        ("test_comment_extractsTextFromBrackets", test_comment_extractsTextFromBrackets),
        ("test_comment_returnsEmptyStringForEmptyBrackets", test_comment_returnsEmptyStringForEmptyBrackets),
        ("test_comment_matchesLastBrackets", test_comment_matchesLastBrackets),
        ("test_comment_returnsNilWhenBracketsNotAtEnd", test_comment_returnsNilWhenBracketsNotAtEnd),
        ("test_comment_extractsCommentFromIssueTitleWithBrackets", test_comment_extractsCommentFromIssueTitleWithBrackets),
        ("test_comment_ignoresTrailingWhitespace", test_comment_ignoresTrailingWhitespace),
    ]
}
