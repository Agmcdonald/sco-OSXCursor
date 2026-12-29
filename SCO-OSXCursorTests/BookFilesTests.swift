import Foundation
import Testing
@testable import SCO_OSXCursor

struct BookFilesTests {
    private func sort(_ names: [String], folders: Set<String> = []) -> BookFiles.Drop {
        BookFiles.sortDrop(
            names.map { URL(fileURLWithPath: "/tmp/\($0)", isDirectory: false) },
            packageExtension: "scobook",
            isDirectory: { folders.contains($0.lastPathComponent) })
    }

    @Test func everySupportedFormatIsImported() {
        let drop = sort(["a.cbz", "b.CBR", "c.pdf", "d.epub"])
        #expect(drop.importable.map(\.lastPathComponent) == ["a.cbz", "b.CBR", "c.pdf", "d.epub"])
        #expect(drop.unsupported.isEmpty)
    }

    @Test func foldersAreImported() {
        let drop = sort(["Batman (2016)"], folders: ["Batman (2016)"])
        #expect(drop.importable.count == 1)
        #expect(drop.unsupported.isEmpty)
    }

    @Test func packagesGoToTheTransferFlow() {
        let drop = sort(["book.scobook", "a.cbz"])
        #expect(drop.packages.map(\.lastPathComponent) == ["book.scobook"])
        #expect(drop.importable.map(\.lastPathComponent) == ["a.cbz"])
    }

    @Test func otherFilesAreReportedNotDropped() {
        let drop = sort(["notes.txt", "pages.zip", "a.cbz"])
        #expect(drop.unsupported.map(\.lastPathComponent) == ["notes.txt", "pages.zip"])
        #expect(drop.importable.count == 1)
    }

    @Test func realFoldersAreRecognized() throws {
        let folder = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        #expect(BookFiles.isDirectory(URL(fileURLWithPath: folder.path, isDirectory: false)))
    }
}
