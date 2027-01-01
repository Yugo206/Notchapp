@testable import NotchBar
import XCTest

final class EventLocationTests: XCTestCase {
    func test_plainLocation_isKeptAsIs() {
        XCTAssertEqual(EventLocation.displayName("Room B204"), "Room B204")
    }

    func test_placePickedInCalendar_keepsItsNameOnly() {
        XCTAssertEqual(
            EventLocation.displayName("Café de Flore\n172 Boulevard Saint-Germain, 75006 Paris, France"),
            "Café de Flore"
        )
    }

    func test_nothingToShow_isNil() {
        for raw in [nil, "", "  ", "\n \n"] as [String?] {
            XCTAssertNil(EventLocation.displayName(raw), String(describing: raw))
        }
    }

    // The link is already behind Join, and names no place.
    func test_linkAlone_isNil() {
        XCTAssertNil(EventLocation.displayName("https://meet.google.com/abc-defg-hij"))
    }

    func test_roomBesideALink_keepsTheRoom() {
        for raw in [
            "Room B, https://zoom.us/j/123",
            "https://zoom.us/j/123 - Room B",
            "Room B (https://zoom.us/j/123)",
            "https://zoom.us/j/123\nRoom B",
        ] {
            XCTAssertEqual(EventLocation.displayName(raw), "Room B", raw)
        }
    }

    func test_signBeforeABasementLevel_isKept() {
        XCTAssertEqual(EventLocation.displayName("-1 Cafeteria"), "-1 Cafeteria")
    }

    func test_surroundingAndRepeatedSpaces_areDropped() {
        XCTAssertEqual(EventLocation.displayName("  Room \t  B204 "), "Room B204")
    }
}
