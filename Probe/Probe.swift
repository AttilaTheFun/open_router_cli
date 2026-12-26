import Foundation
import Testing

@Test func nobodyGetsIn() throws {
    let check = Process()
    check.executableURL = URL(fileURLWithPath: "/bin/bash")
    check.arguments = ["run-bundle.sh"]
    try check.run()
    check.waitUntilExit()
    #expect(check.terminationStatus == 0)
}
