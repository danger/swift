@testable import RunnerLib
import XCTest

final class DangerJSArgumentsTests: XCTestCase {
    func testItChangesTheKebabCaseFailOnErrorsOption() {
        let result = DangerJSArguments.normalized(["--verbose", "--fail-on-errors", "--id", "Danger"])

        XCTAssertEqual(result, ["--verbose", "--failOnErrors", "--id", "Danger"])
    }

    func testItKeepsTheCamelCaseFailOnErrorsOption() {
        XCTAssertEqual(DangerJSArguments.normalized(["--failOnErrors"]), ["--failOnErrors"])
    }

    func testItKeepsTheShortFailOnErrorsOption() {
        XCTAssertEqual(DangerJSArguments.normalized(["-f"]), ["-f"])
    }

    func testItKeepsTheOtherArguments() {
        let arguments = ["--dangerfile", "fail-on-errors.swift", "--text-only"]

        XCTAssertEqual(DangerJSArguments.normalized(arguments), arguments)
    }
}
