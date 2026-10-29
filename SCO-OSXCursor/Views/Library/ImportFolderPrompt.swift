//
//  ImportFolderPrompt.swift
//  SCO-OSXCursor
//
//  Quick Add / Add Files / Scan Folder / drag-and-drop pause before importing
//  to ask which user folder (collection) the new books should go into — an
//  existing one, a new one, or none. Users who never file on import can turn
//  the question off ("Don't ask again" on the sheet, or the toggle in
//  Settings ▸ Library), after which books import straight to the library.
//
//  Choosing the home library folder is NOT part of this: that's offered at
//  first launch (Welcome sheet) and lives in Settings. Without one, books
//  simply import in place.
//
//  Shared by LibraryView and DashboardOverviewView so both import entry
//  points behave identically.
//

import SwiftUI

struct ImportFolderPrompt: ViewModifier {
    /// UserDefaults key for "ask which folder when adding books". Its own key,
    /// not an AppSettings field — a new Codable field would invalidate saved
    /// settings on decode (same reasoning as convertPDFsOnOrganize).
    static let askDefaultsKey = "askFolderOnImport"

    /// True when an import should first ask which folder to file books into.
    static var shouldAsk: Bool {
        UserDefaults.standard.object(forKey: askDefaultsKey) as? Bool ?? true
    }

    /// Presents the sheet. Set alongside `pendingURLs` by the caller.
    @Binding var isPresented: Bool
    /// The URLs whose import is paused while the user decides.
    @Binding var pendingURLs: [URL]
    @ObservedObject var viewModel: LibraryViewModel

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented, onDismiss: { pendingURLs = [] }) {
                ImportFolderChoiceSheet(
                    bookCountText: bookCountText,
                    folders: viewModel.folders.sorted {
                        $0.name.localizedStandardCompare($1.name) == .orderedAscending
                    },
                    offersDontAskAgain: true,
                    onChoice: { choice in
                        let urls = pendingURLs
                        pendingURLs = []
                        isPresented = false
                        guard !urls.isEmpty else { return }
                        Task { await viewModel.importComics(from: urls, folderChoice: choice) }
                    },
                    onCancel: {
                        pendingURLs = []
                        isPresented = false
                    }
                )
            }
    }

    /// "1 book" / "12 books" for plain files; "these books" once a folder is
    /// involved, since its contents aren't counted until import expands it.
    private var bookCountText: String {
        let containsFolder = pendingURLs.contains { $0.hasDirectoryPath }
        let count = pendingURLs.count
        if containsFolder || count == 0 { return "these books" }
        return "\(count) book\(count == 1 ? "" : "s")"
    }
}
