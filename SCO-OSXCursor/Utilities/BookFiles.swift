//
//  BookFiles.swift
//  SCO-OSXCursor
//
//  The file types the Library can import, and the sorting of dropped files
//  into books, .scobook transfer packages, and things SCO can't open.
//

import Foundation

enum BookFiles {
    /// Formats LibraryViewModel.importComics understands.
    static let supportedExtensions: Set<String> = ["cbz", "cbr", "pdf", "epub"]

    static func isSupported(_ url: URL) -> Bool {
        supportedExtensions.contains(url.pathExtension.lowercased())
    }

    struct Drop: Equatable {
        /// Book files and folders, ready for importComics (it expands folders).
        var importable: [URL] = []
        /// .scobook packages for the device-transfer flow.
        var packages: [URL] = []
        var unsupported: [URL] = []
    }

    static func sortDrop(
        _ urls: [URL],
        packageExtension: String,
        isDirectory: (URL) -> Bool = BookFiles.isDirectory
    ) -> Drop {
        var drop = Drop()
        for url in urls {
            if url.pathExtension.lowercased() == packageExtension {
                drop.packages.append(url)
            } else if isSupported(url) || isDirectory(url) {
                drop.importable.append(url)
            } else {
                drop.unsupported.append(url)
            }
        }
        return drop
    }

    /// Asks the file system, opening the sandbox scope first: a dropped URL
    /// can't be inspected on iOS without it.
    static func isDirectory(_ url: URL) -> Bool {
        if url.hasDirectoryPath { return true }
        let accessing = url.startAccessingSecurityScopedResource()
        defer { if accessing { url.stopAccessingSecurityScopedResource() } }
        var isDirectory: ObjCBool = false
        return FileManager.default.fileExists(atPath: url.path, isDirectory: &isDirectory)
            && isDirectory.boolValue
    }
}
