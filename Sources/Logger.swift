import Foundation
import os.log

/// Simple logging utility for OverlayX
enum Logger {
    private static let subsystem = "com.saml1211.overlayx"
    private static let log = OSLog(subsystem: subsystem, category: "general")

    static func info(_ message: String) {
        os_log("%{public}s", log: log, type: .info, message)
    }

    static func error(_ message: String) {
        os_log("%{public}s", log: log, type: .error, message)
    }

    static func debug(_ message: String) {
        os_log("%{public}s", log: log, type: .debug, message)
    }
}
