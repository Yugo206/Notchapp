import Foundation

/// Compact countdown rendered next to the menu-bar icon. It answers "how long
/// until this is over?" while an event or a break runs and, when asked to,
/// "how long until the next one?" before an event later today — a few glyphs
/// either way, so it never competes with the notch panel for detail.
enum MenuBarLabel {
    static func text(
        for snapshot: EventProgressSnapshot,
        enabled: Bool,
        includesNextEvent: Bool = false,
        locale: Locale = .current
    ) -> String? {
        guard enabled else { return nil }
        if let remaining = text(remainingSeconds: snapshot.remainingSeconds, locale: locale) {
            return remaining
        }
        guard includesNextEvent,
              let wait = text(remainingSeconds: snapshot.secondsUntilStart, locale: locale) else { return nil }
        // Worded apart from the remaining time, which it would otherwise read
        // exactly like: `in 12 min` is a wait, `12 min` is what is left.
        return Localized.string("in \(wait)", locale: locale)
    }

    static func text(remainingSeconds: Int?, locale: Locale = .current) -> String? {
        guard let remainingSeconds, remainingSeconds > 0 else { return nil }

        // Round up: a countdown that reads "0 min" while the event is still
        // running is wrong, and the last minute should tick away as "1 min".
        let totalMinutes = (remainingSeconds + 59) / 60
        let hours = totalMinutes / 60
        let minutes = totalMinutes % 60

        guard hours > 0 else {
            return Localized.string("\(minutes) min", locale: locale)
        }

        let paddedMinutes = String(format: "%02d", minutes)
        return Localized.string("\(hours)h\(paddedMinutes)", locale: locale)
    }
}
