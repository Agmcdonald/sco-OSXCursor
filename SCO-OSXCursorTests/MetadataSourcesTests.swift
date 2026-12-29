import Foundation
import Testing
@testable import SCO_OSXCursor

/// The 1.0 release contacts Metron and Open Library only.
struct MetadataSourcesTests {
    @Test func onlyMetronIsOfferedForComics() {
        #expect(ComicSource.available == [.metron])
    }

    @Test func storedOrMissingChoicesResolveToMetron() {
        #expect(ComicSource.resolve("ComicVine") == .metron)
        #expect(ComicSource.resolve("Metron") == .metron)
        #expect(ComicSource.resolve(nil) == .metron)
        #expect(ComicSource.resolve("nonsense") == .metron)
    }

    @Test func onlyOpenLibraryIsOfferedForBooks() {
        #expect(MetadataSources.bookSourceNames == ["Open Library"])
    }

    @Test func disabledServicesNeverCountAsConfigured() {
        #expect(!ComicVineConfig.hasKey)
        #expect(!HardcoverConfig.hasToken)
    }

    @Test func googleBooksReturnsNothingWithoutARequest() async throws {
        let volume = try await GoogleBooksService.shared.lookupByISBN("9780000000000")
        #expect(volume == nil)
        let results = try await GoogleBooksService.shared.search(title: "Test", author: nil)
        #expect(results.isEmpty)
    }

    @Test func leftoverSuggestionsFromDisabledServicesAreIgnored() {
        let comicVine = CVCandidate(
            id: 1, name: "Old", startYear: nil, publisher: nil, issueCount: nil)
        let metron = CVCandidate(
            id: 2, name: "New", startYear: nil, publisher: nil, issueCount: nil,
            provider: "Metron")
        let json = CVCandidate.encodeList([comicVine, metron])
        #expect(CVCandidate.decodeList(json).count == 2)
        #expect(CVCandidate.usableList(json).map(\.id) == [2])
        #expect(CVCandidate.usableList(CVCandidate.encodeList([comicVine])).isEmpty)
    }
}
