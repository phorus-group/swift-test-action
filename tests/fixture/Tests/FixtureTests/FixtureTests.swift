import Fixture
import XCTest

final class FixtureTests: XCTestCase {
    func testAdds() {
        XCTAssertEqual(add(1, 2), 3)
    }

    func testFailsWhenAsked() {
        XCTAssertNil(ProcessInfo.processInfo.environment["FIXTURE_FAIL"])
    }
}
