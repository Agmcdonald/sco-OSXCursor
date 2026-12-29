//
//  MetadataSources.swift
//  SCO-OSXCursor
//
//  Which online lookup services this release may contact.
//
//  SCO is a paid app. ComicVine's API is non-commercial only, Google Books
//  bars charging users for an app that uses its API without permission, and
//  Hardcover asks apps not to collect personal tokens. All three stay off
//  until that changes. Flipping a flag back on restores the service, its
//  settings, and its match candidates; nothing else needs to change.
//
//  Metadata already fetched from a disabled service stays in the library.
//

import Foundation

enum MetadataSources {
    static let comicVineEnabled = false
    static let googleBooksEnabled = false
    static let hardcoverEnabled = false

    /// Book (EPUB) sources that will actually be searched, in lookup order.
    static var bookSourceNames: [String] {
        var names = ["Open Library"]
        if googleBooksEnabled { names.append("Google Books") }
        if HardcoverConfig.hasToken { names.append("Hardcover") }
        return names
    }

    /// "Open Library" / "Open Library and Google Books" / …
    static var bookSourceList: String {
        bookSourceNames.formatted(.list(type: .and))
    }
}
