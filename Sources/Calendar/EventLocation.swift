import Foundation

/// The place of an event, as short as it can be said: a room or a venue name.
enum EventLocation {
    private static let separators = CharacterSet.whitespaces.union(CharacterSet(charactersIn: ",;:|-–—"))

    /// What to show for EventKit's free-form location, or `nil` when it names
    /// no place. Picking a place in Calendar stores its name, then its address
    /// on the next lines: the name alone is kept. Links are left out — they
    /// are what **Join** opens, and say nothing about where to go.
    static func displayName(_ raw: String?) -> String? {
        raw?
            .components(separatedBy: .newlines)
            .lazy
            .map(withoutLinks)
            .first { !$0.isEmpty }
    }

    private static func withoutLinks(_ line: String) -> String {
        let words = line.split(whereSeparator: \.isWhitespace)
        let kept = words.filter { !$0.contains("://") }
        let text = kept.joined(separator: " ")
        // Only a dropped link leaves a separator dangling. Anywhere else it is
        // part of the name, as in "-1 Cafeteria".
        return kept.count == words.count ? text : text.trimmingCharacters(in: separators)
    }
}
