//
//  UserManualView.swift
//  SCO-OSXCursor
//
//  Created by SCO Assistant
//

import SwiftUI

@MainActor
struct UserManualView: View {
    @State private var searchText = ""
    
    let shortcuts = [
        ("Next Page", "→"),
        ("Previous Page", "←"),
        ("Show Controls", "↑"),
        ("Hide Controls", "↓"),
        ("Toggle Controls", "Space"),
        ("Close/Exit", "Esc"),
        ("Open Highlighted Book (Library)", "Space / Return"),
        ("Edit Metadata (Library)", "⌘E"),
        ("Show Info (Library)", "⌘I")
    ]
    
    var filteredShortcuts: [(String, String)] {
        if searchText.isEmpty { return shortcuts }
        return shortcuts.filter { $0.0.localizedCaseInsensitiveContains(searchText) || $0.1.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xxl) {

                // Header
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("User Manual")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(TextColors.primary)
                    Text("Learn how to use Super Comic Organizer")
                        .font(Typography.body)
                        .foregroundColor(TextColors.secondary)
                }
                .padding(.bottom, Spacing.md)

                // 0. How to Start
                ManualSection(
                    title: "How to Start",
                    icon: "flag.checkered",
                    description: "New to SCO? Do these first."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "1.circle.fill",
                            title: "Set a Home Library Folder",
                            description:
                                "Go to Settings → Home Library and choose a folder on your device — this is where SCO drops and organizes your books, filing each one into Publisher/Series folders with a clean filename. Pick a purely local folder (Documents, Downloads, or a dedicated Comics folder): iCloud Drive, Dropbox, Google Drive, and network drives don't allow auto-sorting."
                        )

                        FeatureRow(
                            icon: "2.circle.fill",
                            title: "Add Your First Books",
                            description:
                                "Press Quick Add in the Library (or Add Files / Scan Folder on the Dashboard) and pick your comic files or a whole folder. SCO reads each filename to detect the series, issue, and publisher, then files the book into your home library automatically. If you haven't set a home library yet, SCO offers to set one up right there."
                        )

                        FeatureRow(
                            icon: "bolt.fill",
                            title: "Quick Actions: Fast & Automatic",
                            description:
                                "Quick Add, Add Files, and Scan Folder import immediately — no questions asked. Detection runs on filenames and folder names, and anything SCO can't identify gets parked safely: books without a recognized publisher go to the 'Unknown Publisher' folder and show a ? badge until you fix them. Best for grabbing books fast and cleaning up later."
                        )

                        FeatureRow(
                            icon: "folder.badge.plus",
                            title: "Organize & Add Books: Review First (Mac)",
                            description:
                                "The Organize & Add Books button routes to the Organize tab, which stages files BEFORE they enter your library. You review what was detected for each book, correct anything that's wrong, fetch metadata (comics from ComicVine or Metron, eBooks from the book sources), and optionally group the batch into a folder — then press Apply to import. Best for big batches or messy filenames you want to verify first."
                        )

                        FeatureRow(
                            icon: "questionmark.circle.fill",
                            title: "Fix Unknowns Whenever",
                            description:
                                "Books with a ? badge just need a publisher. Edit the book (or select several and bulk-edit), set the publisher, and SCO automatically re-files it into the right folder — no manual file moving needed."
                        )
                    }
                }

                // 1. Library Section
                ManualSection(
                    title: "Library & Organization",
                    icon: "books.vertical",
                    description: "Your digital comic collection, organized automatically."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "magnifyingglass",
                            title: "Smart Search & Filtering",
                            description:
                                "Find comics instantly using the search bar, then combine filters freely — every chip is a toggle, so you can select multiple statuses, publishers, series, years, content ratings, and file types at once (e.g. PDF + EPUB from Marvel + DC in 2015 + 2016). Within a group selections broaden the results; across groups they narrow them. 'All' clears a group, and each active selection shows as a removable badge. Use the View options to switch between Grid, List, and Publisher workflows."
                        )

                        FeatureRow(
                            icon: "slider.horizontal.3",
                            title: "Dynamic Cover Grid",
                            description:
                                "Adjust the size of the covers in your library using the zoom slider. Scale up for large artwork, or zoom out for a dense, easy-to-browse layout while keeping all metadata readable."
                        )

                        FeatureRow(
                            icon: "checkmark.bubble.fill",
                            title: "Metadata Status Tags",
                            description:
                                "A small speech-bubble tag next to each book shows how complete its metadata is at a glance. Books that have never had a metadata lookup show no tag at all. You can turn these tags off entirely in Settings → Appearance."
                        )

                        // Metadata status legend
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            MetadataDotLegendRow(
                                assetName: "MetaComplete",
                                label: "Green check — Complete",
                                detail: "Series, publisher, issue #, year, writer, artist, cover artist, and colorist are all filled."
                            )
                            MetadataDotLegendRow(
                                assetName: "MetaPartial",
                                label: "Yellow ! — Partial",
                                detail: "Some fields are filled, but not the full set (includes books with only series & publisher)."
                            )
                            MetadataDotLegendRow(
                                assetName: "MetaFailed",
                                label: "Red ✕ — Lookup failed",
                                detail: "A metadata search was attempted but came back empty."
                            )
                            MetadataDotLegendRow(
                                assetName: nil,
                                label: "No tag — Not attempted",
                                detail: "No metadata lookup has been run yet and nothing is filled in."
                            )
                        }
                        .padding(Spacing.md)
                        .background(BackgroundColors.secondary.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(BorderColors.subtle, lineWidth: 1)
                        )

                        FeatureRow(
                            icon: "folder.badge.gearshape",
                            title: "Auto-Organization",
                            description:
                                "When importing comics (.cbz, .cbr, .pdf), SCO uses advanced pattern matching to detect the Publisher, Series, and Issue number. Turn on Auto-Organize in Settings to have files automatically sorted into nested folders."
                        )

                        FeatureRow(
                            icon: "house.and.flag",
                            title: "Home Library Folder",
                            description:
                                "Set a Home Library folder in Settings → Home Library to have every confirmed comic automatically moved into a Publisher/Series/ folder structure. The file is also renamed to a clean format (e.g. \"Batman #001 (2025).cbz\") as part of the move."
                        )

                        FeatureRow(
                            icon: "folder.arrow.turn.up.right",
                            title: "Relocating Your Library",
                            description:
                                "If you ever need to move your comic library to a new drive or folder, use the 'Relocate Library' tool in Settings to bulk-update your file paths quickly without losing your database."
                        )

                        LibraryFolderTreeDiagram()

                        // Cloud & Network Drive warning callout
                        HStack(alignment: .top, spacing: Spacing.sm) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(AccentColors.warning)
                                .font(.system(size: 14, weight: .semibold))
                                .padding(.top, 2)
                            VStack(alignment: .leading, spacing: Spacing.xs) {
                                Text("Important: Avoid Cloud & Network Drives")
                                    .font(Typography.bodySmall.weight(.semibold))
                                    .foregroundColor(AccentColors.warning)
                                Text("Due to macOS App Sandbox restrictions, SCO cannot create folders or move files inside iCloud Drive, Google Drive, Dropbox, OneDrive, or Network/NAS drives. If your Home Library is set to one of these locations, auto-sorting will silently fail.\n\nChoose a purely local folder instead — Downloads, Documents, or a dedicated folder on your Mac's internal drive all work perfectly.")
                                    .font(Typography.caption)
                                    .foregroundColor(TextColors.secondary)
                                    .lineSpacing(4)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                        .padding(Spacing.md)
                        .background(AccentColors.warning.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(AccentColors.warning.opacity(0.3), lineWidth: 1)
                        )

                        FeatureRow(
                            icon: "checklist",
                            title: "Selecting Many Books at Once",
                            description:
                                "Enter selection mode with the Select button — or, on Mac, simply long-click any cover to jump straight into selection mode with that book selected. 'Select All' grabs everything matching your current search or filter — search a series first to target it precisely. On Mac, shift-click selects every book between your last click and the new one, and Escape clears the selection and exits selection mode. On iPad, tap one book, then long-press another and choose 'Select Range to Here'."
                        )

                        FeatureRow(
                            icon: "square.and.pencil",
                            title: "Bulk Editing",
                            description:
                                "With books selected, press 'Edit Fields' to change any metadata — series, publisher, year, format, credits, summary — on all of them at once. Fields you leave empty are untouched. In Organize, check staged files and use 'Edit Checked' the same way."
                        )

                        FeatureRow(
                            icon: "book.closed",
                            title: "Mark as Read & Unread",
                            description:
                                "Right-click (or long-press) a book to 'Mark as Read' or 'Mark as Unread' — unread also resets its reading progress back to page one. With several books selected, use the 'Mark as…' menu in the selection toolbar to update them all at once."
                        )

                        FeatureRow(
                            icon: "trash",
                            title: "Deleting Books & Files",
                            description:
                                "Deleting a book (from its right-click/long-press menu, or 'Delete' in the selection toolbar) removes it from your SCO library but leaves the original file untouched on your drive. To delete the underlying files from your device too, use a folder: gather the books into a folder, then choose 'Delete Folder' → 'Delete Files from Device'. Either way nothing is lost right away: deleted books — and their files, for device deletes — go to the Trash in Maintenance. Restore brings a book back with its metadata, reading progress, and folders (and puts its file back where it was). The Trash's retention setting decides how long items wait there before they're cleared automatically — 30 days by default, or 'Never Delete' to keep them until you say so. Only 'Empty Trash' and 'Delete Now' in Maintenance remove anything for good."
                        )

                        FeatureRow(
                            icon: "folder.badge.questionmark",
                            title: "Fixing Missing Files",
                            description:
                                "If a comic's file gets moved or renamed outside the app, the book is flagged with a ⚠ badge. Right-click (or long-press) it and choose 'Locate File…', then pick the file in its new location — the book re-links to it and the warning clears. This is handy when iCloud, an external drive, or a reorganization moves things around."
                        )

                        FeatureRow(
                            icon: "arrow.triangle.branch",
                            title: "Corrections Re-File Your Books",
                            description:
                                "When you correct a publisher, series, year, or format, books inside your Home Library are automatically moved to the right folder and renamed — and folders left empty by the move (like a misspelled publisher) are cleaned up."
                        )

                        FeatureRow(
                            icon: "externaldrive",
                            title: "Sort by File Size",
                            description:
                                "The sort menu includes File Size (largest first) — perfect for finding which books are taking up the most disk space."
                        )
                    }
                }

                // 1a2. Folders & Collections
                ManualSection(
                    title: "Folders & Collections",
                    icon: "folder",
                    description: "Group books into your own collections — without moving any files."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "folder.badge.plus",
                            title: "Create Folders & Add Books",
                            description:
                                "Folders are your own collections (like \"Marvel Events\" or \"Currently Reading\"). Make one from the scope bar's Folders ▾ menu or the New Folder card in Folder view. To add books, right-click (or long-press) a book and choose 'Add to Folder', or enter Select mode, pick several, and use 'Add to Folder' in the toolbar. To take books out again, use 'Remove from Folder' in the same right-click menu or Select-mode toolbar — when you're browsing inside a folder there's a direct 'Remove from \"<folder>\"' shortcut. A book can live in as many folders as you like, and folders never move or rename your files — they're purely organizational."
                        )

                        FeatureRow(
                            icon: "rectangle.3.group",
                            title: "The Scope Bar",
                            description:
                                "Below the search bar, three quick scopes keep things tidy: 'All Books' shows your whole library, 'Unfiled' shows books that aren't in any folder yet, and the 'Folders ▾' dropdown lists every collection alphabetically with its count. Pick one to filter the grid to it."
                        )

                        FeatureRow(
                            icon: "folder",
                            title: "Folder View",
                            description:
                                "The folder icon in the View toggle opens a grid of collection cards, each with a cover collage and book count, plus 'All Books' and 'Unfiled' cards. Folder view honours the Sort menu, so you can order collections by name, date created, recently modified, or book count. Tap a card to open that collection; right-click (or long-press) a card to Rename it, Set its Cover, or Delete it."
                        )

                        FeatureRow(
                            icon: "photo.on.rectangle.angled",
                            title: "Customizing a Folder's Cover",
                            description:
                                "By default a folder card shows a 2×2 collage of its four most recent covers. To give a collection its own look, right-click (or long-press) its card and open 'Set Cover'. On iPad you can pick 'Choose from Photos…' to use a shot from your photo library or 'Choose from Files…' for an image saved in Files; on Mac, 'Choose Picture…' opens any image on your drive. Either way, or choose 'Pick a Book…' to let one member book's cover represent the whole folder. Pick 'Use Book Collage' anytime to return to the default four-book look. A custom cover only changes how the card looks — it never moves or alters your files."
                        )

                        FeatureRow(
                            icon: "arrow.left.and.right.square",
                            title: "Per-Folder Reading Style & Vertical Zoom",
                            description:
                                "Right-click (or long-press) a folder card to set defaults every member book inherits. 'Set Reading Style' picks Western, Manga (Right-to-Left), or Vertical Scroll for the whole collection. 'Set Vertical Zoom' chooses how wide pages open in Vertical Scroll mode, with a live preview using one of the folder's own covers so you can see the exact width before saving. A book where you've set your own style or zoom keeps its personal setting — folder defaults only fill in when a book has none. Works identically on Mac, iPad, and iPhone."
                        )

                        FeatureRow(
                            icon: "folder.badge.plus",
                            title: "Folders Inside Folders",
                            description:
                                "Folders can nest. Right-click (or long-press) any folder card and choose 'New Subfolder…' to create one inside it, or use 'Move To' to move an existing folder into another (or back to the top level). A folder with subfolders shows a small count badge, and tapping its card drills in — a breadcrumb bar at the top gives you Back and an 'All books' button, and the New Folder card at that level creates folders inside the one you're browsing. To open a parent folder's books directly, use 'Open Books' in its right-click menu. Nested folders appear with their full path (like 'Marvel › Events') in the scope bar and Add to Folder menus."
                        )

                        FeatureRow(
                            icon: "list.number",
                            title: "Custom Reading Order",
                            description:
                                "Reading order matters for events and long runs, so folders support a hand-arranged order. Right-click (or long-press) a folder card and choose 'Reorder Books…', then drag the books into the order you want and Save. View the arrangement anytime by picking 'Folder Order' in the Sort menu while inside that folder — books you add later automatically line up at the end until you reorder again."
                        )

                        FeatureRow(
                            icon: "trash",
                            title: "Deleting a Folder",
                            description:
                                "Choosing 'Delete Folder' on a collection gives you three choices: 'Delete Folder Only' removes just the collection and leaves every book in your library; 'Remove Books from App' also removes those books from SCO but leaves the files on your drive; and 'Delete Files from Device' takes the underlying comic files off your device too. With either of the last two, the books — and their files, for a device delete — move to the Trash in Maintenance, where you can restore them until your retention period runs out (30 days by default)."
                        )

                        FeatureRow(
                            icon: "magnifyingglass",
                            title: "Search Always Finds Everything",
                            description:
                                "Searching always looks across your entire library, even while a folder is selected — so a book is never hidden by your current scope. While you're searching, every result that lives in a folder shows a small folder chip on its cover (with '+1', '+2'… if it's in several); tap the chip to jump into that folder with the book highlighted and scrolled into view. 'Reveal in Folder' from a book's menu does the same."
                        )
                    }
                }

                // 1b. Importing Section
                ManualSection(
                    title: "Importing Comics",
                    icon: "square.and.arrow.down",
                    description: "From messy filenames to a clean, organized library."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        OrganizeFlowDiagram()

                        FeatureRow(
                            icon: "plus",
                            title: "Quick Add (Mac & iPad)",
                            description:
                                "Quick Add imports files straight into the library and, when auto-sort is on, files them into your home library's Publisher/Series folders. Books whose publisher can't be detected wait in 'Unknown Publisher' (marked with a ? badge) until you set one — fixing the publisher re-files them automatically. It accepts folders too: on iPad, navigate INTO a folder in the Files picker and tap 'Open' — every comic inside (including subfolders) is imported."
                        )

                        FeatureRow(
                            icon: "folder.badge.plus",
                            title: "Import Straight into a Folder",
                            description:
                                "Quick Add always imports instantly. When you stage files in Organize and press 'Apply All Ready' with more than one book, SCO asks if you'd like to group them — create a new folder, add them to an existing one, or just import to the library. Applying a single book skips the question."
                        )

                        FeatureRow(
                            icon: "folder.badge.plus",
                            title: "Organize & Scan Folder (Mac)",
                            description:
                                "The Organize tab stages files before import so you can review what was detected. 'Scan Folder…' pulls in an entire folder tree. Files with embedded ComicInfo.xml fill in automatically; the rest are parsed from their filenames and folder names."
                        )

                        FeatureRow(
                            icon: "doc.badge.gearshape",
                            title: "Convert PDFs to CBZ",
                            description:
                                "PDFs can be converted to CBZ automatically when confirmed (Settings → Organization), or merged — check two or more staged PDFs and choose Merge into One CBZ. Originals are kept under \"Converted PDFs\" in your home library. You can also convert any PDF already in your library from its right-click menu."
                        )

                        FeatureRow(
                            icon: "number",
                            title: "Book Formats: Issue, One-Shot, Volume",
                            description:
                                "Every book has a format. Issues need an issue number ('Series #012 (1994)'). One-shots and graphic novels don't — they're named 'Series (Year)'. Collected editions and manga become Volumes ('Series Vol. 03 (Year)'). The format is auto-detected and can be changed with the picker in Organize's File Details — or any time after import from Edit Metadata → Item Type."
                        )

                        FeatureRow(
                            icon: "checkmark.circle.fill",
                            title: "Ready vs. Pending",
                            description:
                                "Books the app is confident about are marked Ready and can be imported in one batch with 'Apply All Ready'. Pending books just need a missing field — fill it in the inspector, or check several and bulk-edit them."
                        )
                    }
                }

                // 1c. Knowledge & Learning
                ManualSection(
                    title: "Knowledge & Learning",
                    icon: "brain.head.profile",
                    description: "The app gets smarter with every book you confirm."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "graduationcap",
                            title: "It Learns From Corrections",
                            description:
                                "Confirming an import teaches the app that series' publisher and format. If you correct a parsed name (say 'ASM' to 'Amazing Spider-Man'), the old name becomes an alias — the next file with that name identifies itself automatically. Folder names help too: a file inside 'Marvel Comics/Amazing Spider-Man/' inherits both."
                        )

                        FeatureRow(
                            icon: "brain.head.profile",
                            title: "The Learning Tab",
                            description:
                                "See everything the app has learned: each known series with its publisher, format, aliases, and how many books you own — plus the history of your corrections. Right-click a series and 'Forget This Series' if it learned something wrong."
                        )

                        FeatureRow(
                            icon: "book.closed",
                            title: "Knowledge Base Deep-Dive",
                            description:
                                "In the Knowledge tab, select any series, publisher, writer, or artist to see live stats from your library: book counts, year ranges, contributors, disk usage, and every related book. Pick a writer to see everything they've worked on."
                        )

                        FeatureRow(
                            icon: "sparkles",
                            title: "Suggestions Stay Clean",
                            description:
                                "Autocomplete suggestions come from your library. When a correction leaves an old name (like a misspelled publisher) with no books, it's removed from suggestions automatically. You can also delete any entry manually in the Knowledge tab."
                        )
                    }
                }

                // 2. Reading Section
                ManualSection(
                    title: "Reading Experience",
                    icon: "book.pages",
                    description: "A seamless, gesture-driven comic reader."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {

                        // Mockup of the Reader Tap Zones
                        ReaderZonesMockup()
                            .padding(.vertical, Spacing.md)

                        FeatureRow(
                            icon: "hand.tap",
                            title: "Navigation & Menus",
                            description:
                                "Tap the left edge (15%) to go to the previous page. Tap the right edge (15%) to go to the next page. Tap anywhere in the center (70%) to toggle the reading controls and menu."
                        )

                        FeatureRow(
                            icon: "arrow.left.and.right",
                            title: "Swiping & Zooming",
                            description:
                                "You can also swipe left or right to turn pages. Pinch to zoom into panels, or double-tap a panel to zoom straight in on it — the spot you tap stays where your finger was, so you land on the art you aimed at. Double-tap again to zoom back out. On Mac, double-click does the same. When zoomed in, edge taps are disabled so you can pan around safely—just swipe to navigate."
                        )

                        FeatureRow(
                            icon: "rectangle.split.2x1",
                            title: "Two-Page Spreads",
                            description:
                                "The reader automatically detects two-page spreads. On iPad, turning your device to landscape mode activates Dual-Page mode automatically (adjustable in settings)."
                        )

                        FeatureRow(
                            icon: "text.book.closed",
                            title: "Reading Styles",
                            description:
                                "Enjoy your comics exactly how they were meant to be read. Set per-book Reading Styles including Western, Manga (Right-to-Left), and Vertical Scroll — on Mac via the Presets menu in the reader's top bar, on iPad via the '…' menu. You can also set a style for a whole folder: right-click (or long-press) a folder card in the Folders view and choose Set Reading Style — every book in it inherits the style unless it has its own override."
                        )

                        FeatureRow(
                            icon: "arrow.left.and.right.square",
                            title: "Vertical Scroll Zoom — Remembered Per Book",
                            description:
                                "In Vertical Scroll mode, control how wide pages sit on screen with the width slider in the reader controls — or simply pinch: trackpad pinch on Mac, two fingers on iPad and iPhone. The slider and pinch stay in sync, and your chosen width is remembered per book, so every book reopens exactly as you left it. Your reading position in the strip is saved too. For webtoon-heavy collections, set a folder-wide default width with 'Set Vertical Zoom' on the folder's card — books without their own zoom follow the folder."
                        )

                        FeatureRow(
                            icon: "book.pages",
                            title: "Books: Page Mode & Scroll Mode",
                            description:
                                "EPUB books open in Page mode by default — text fills the screen and tapping the right or left edge (or swiping, or the arrow keys) turns exactly one page, like a Kindle. Taps never skip chapters: at a chapter's first or last page, a tap brings up the reader bar, where Previous/Next change chapters. Prefer to scroll? The page/scroll button in the reader bar switches this book to continuous scrolling, where edge taps advance one screenful instead. Font size goes up to 56pt for large-print reading, and the choice is remembered per book."
                        )

                        FeatureRow(
                            icon: "hand.draw",
                            title: "Closing the Reader (iPad)",
                            description:
                                "Swipe down to close the book. In Vertical Scroll mode, swiping down scrolls backward through the strip instead — pull down from the very top edge of the screen to close, or use the X button."
                        )

                        FeatureRow(
                            icon: "square.grid.3x3",
                            title: "All Pages Grid",
                            description:
                                "Open the grid icon in the reader's top bar to see thumbnails of every page and jump anywhere instantly. Thumbnails load on demand, so even very large books open the grid without delay."
                        )

                        FeatureRow(
                            icon: "arrow.forward.circle",
                            title: "Up Next — Jump to the Next Book",
                            description:
                                "Turn forward past the last page and SCO shows an 'Up Next' preview of the next book in your library's current sort order, with its cover. Turn forward once more — or tap Start Reading — to flow straight into it like turning a page. Tap anywhere else to dismiss and stay where you are."
                        )
                    }
                }

                // 3. Metadata & Publishing
                ManualSection(
                    title: "Metadata & Customization",
                    icon: "tag",
                    description: "Perfect your comic's underlying data."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "info.circle",
                            title: "Viewing a Book's Info",
                            description:
                                "To see everything known about a book without editing it, choose 'Show Info' from its right-click/long-press menu, press ⌘I with the book highlighted, or use the ⓘ button in the toolbar (Mac). The Info panel shows the cover, all filled-in metadata (series, creators, summary, tags, rating), which source supplied the metadata (ComicVine, Open Library, Google Books, Hardcover, or entered manually), and file details. On iPad it slides up as a sheet you can drag to full height."
                        )

                        FeatureRow(
                            icon: "pencil",
                            title: "Editing Metadata",
                            description:
                                "Right-click (or long-press) a comic and select 'Edit Metadata', or press ⌘E with the book highlighted. Changes are kept as a 'draft' until you press Save. This updates the internal database and renames the file if Auto-Organize is on."
                        )

                        FeatureRow(
                            icon: "arrow.left.arrow.right.square",
                            title: "Item Type & Format: Comic vs Book",
                            description:
                                "The edit sheet's Item Type picker reclassifies any non-EPUB file. Mark a PDF picture book or novel as a Book and it gets the book layout and fetches from the book sources; comics can also switch format between Issue, One-Shot, and Volume (one-shots like Bingo Love don't need an issue number). These changes apply immediately — no Save needed."
                        )

                        FeatureRow(
                            icon: "sparkle.magnifyingglass",
                            title: "Comic Metadata: ComicVine or Metron",
                            description:
                                "Comics can fetch from two databases: ComicVine (free API key) or Metron (free account, username & password). Pick your preferred source under Settings → Comic Metadata Source — it drives the fetch buttons, right-click fetch, and batch fetch. Both pull publisher, creators, summary, and cover dates; Metron also fills story arcs, characters, teams, and the in-store date. The edit sheet always offers the other source too ('Fetch from … instead'), so you can try both on a stubborn book."
                        )

                        FeatureRow(
                            icon: "arrow.clockwise",
                            title: "Re-fetch Replaces Wrong Data",
                            description:
                                "A book's first fetch only fills in blanks, so anything already entered is preserved. A Re-fetch (from the edit sheet, a right-click on an already-fetched book, or the selection bar's Re-fetch option) deliberately replaces the fetched fields with fresh data from the source — perfect for healing wrong or junk metadata that came embedded in the file. Every fetch is still undoable with Revert."
                        )

                        FeatureRow(
                            icon: "books.vertical",
                            title: "Book Metadata: Open Library, Google Books & Hardcover",
                            description:
                                "EPUBs and anything classified as a Book fetch from up to three book databases instead of ComicVine — no account needed for Open Library and Google Books; add a free Hardcover token in Settings for a third source with strong indie coverage. Matching is exact by the book's embedded ISBN when it has one, otherwise by title and author. Recently or independently published books may not be indexed anywhere yet — that's the database, not the app."
                        )

                        FeatureRow(
                            icon: "magnifyingglass",
                            title: "Search Matches & Links",
                            description:
                                "When an automatic book match misses, open Search Matches in the edit sheet: adjust the title or author and pick from ranked results across all sources (each labeled with where it came from). You can also paste an Open Library work link, an Amazon book page link, or a bare ISBN to match directly."
                        )

                        FeatureRow(
                            icon: "checklist",
                            title: "Reviewing Batch Matches",
                            description:
                                "When you fetch metadata for several books across different series, SCO can stop and let you confirm each match before saving. By default it auto-applies high-confidence matches and only opens the review queue for the uncertain ones — step through them with Confirm, Choose a different match, or Skip. Turn off 'Auto-Apply Confident Matches' in Settings → ComicVine Metadata to review every book instead."
                        )

                        FeatureRow(
                            icon: "arrow.uturn.backward",
                            title: "Reverting a Metadata Fetch",
                            description:
                                "Applied the wrong match? Right-click (or long-press) the book and choose the Revert option to restore exactly the metadata it had before the last fetch — whichever source it came from. Your reading progress, tags, covers, and reader preferences are never touched by a fetch, so they're always safe."
                        )

                        FeatureRow(
                            icon: "square.and.arrow.down",
                            title: "Save Metadata to File (ComicInfo.xml)",
                            description:
                                "Once a book's metadata is right, you can write it back into the CBZ itself: choose 'Save Metadata to File' from the right-click/long-press menu, or select several books and use the selection bar's Save to File. SCO embeds a standard ComicInfo.xml inside the archive, so the series, issue, creators, and summary travel with the file into any other reader (Kavita, Komga, Panels…). Fields SCO doesn't track — and page lists written by other taggers — are preserved, and the file is only replaced after the rewritten archive verifies cleanly. CBZ only; other formats are skipped. Prefer it hands-off? Turn on 'Automatically Save Metadata into CBZ Files' under Settings → File Metadata and every edit, fetch, or bulk change writes itself into the file."
                        )

                        FeatureRow(
                            icon: "square.stack.3d.down.right",
                            title: "Merging Several CBZ Files Into One",
                            description:
                                "Collecting a run into a single book? Select the issues, then choose 'Merge to CBZ' in the selection bar (iPad and iPhone: More → Merge into CBZ…). The sheet lists the parts in reading order — sort them by file name or nudge any of them up and down — and lets you name the merged book and set its series, publisher, year, and volume before it's written as a standard ComicInfo.xml inside the new archive. Pages are copied in order and renumbered as one sequence, so the merged file reads front-to-back everywhere. Nothing is overwritten: the merged archive is built aside, verified, and only then saved into your Home Library (or a folder you pick), and your original files are left exactly as they were unless you tick 'Move the original files to the Trash' — and even then they go to SCO's Trash, restorable from Maintenance. CBZ only; any PDF, CBR, or EPUB in the selection is listed as left out instead of being silently dropped — to include a PDF, convert it to CBZ first (right-click → Convert to CBZ), then merge."
                        )

                        FeatureRow(
                            icon: "photo.artframe",
                            title: "Publisher Banners",
                            description:
                                "In the Publisher view, you can click the pencil icon on a publisher's banner to upload a custom 230x100 branding image. Use the 'Manage Publisher Banners' option in Settings for bulk edits."
                        )

                        FeatureRow(
                            icon: "arrow.triangle.2.circlepath",
                            title: "Regenerating Covers",
                            description:
                                "If a cover is missing or corrupted, select 'Regenerate Cover' from the right-click menu to safely extract a new high-quality thumbnail from the archive."
                        )
                    }
                }

                // 4. Dashboard & Tracking
                ManualSection(
                    title: "Dashboard Tracking",
                    icon: "chart.bar",
                    description: "Keep track of your reading habits."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "calendar.badge.clock",
                            title: "Reading Heatmap",
                            description:
                                "The Dashboard tracks your daily reading activity throughout the year. See your streaks, total pages read, and books finished."
                        )

                        FeatureRow(
                            icon: "list.star",
                            title: "Want to Read & Currently Reading",
                            description:
                                "Add comics to your 'Want to Read' list (from the selection toolbar or context menu) to keep them accessible at the top of the Library and Dashboard. Track the books you've started in the 'Currently Reading' section."
                        )

                        FeatureRow(
                            icon: "heart.text.square",
                            title: "Library Health",
                            description:
                                "The Health tab shows an overall health score for your collection and flags issues it finds — potential duplicates, missing metadata, missing cover art, and missing files. Each issue card has a 'Fix in Maintenance' button that jumps you straight to the right tool, and duplicates open a review sheet where you can compare copies and remove or delete the extras."
                        )
                    }
                }

                // 4a. Send to Another Device
                ManualSection(
                    title: "Send to Another Device",
                    icon: "ipad.and.arrow.forward",
                    description: "Move books between your Mac and iPad — file, metadata, and reading progress together."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        SendToDeviceDiagram()

                        FeatureRow(
                            icon: "square.and.arrow.up",
                            title: "Sending Books",
                            description:
                                "Right-click (or long-press) a book and choose 'Send to Device…', or select several and use 'Send to Device' in the selection toolbar. SCO packages each book — the comic file plus its metadata and reading progress — into a .scobook package. Press 'Send…' and pick AirDrop in the share menu to beam it straight to your iPad (or save it to Files to move it any other way)."
                        )

                        FeatureRow(
                            icon: "square.and.arrow.down",
                            title: "Receiving Books",
                            description:
                                "Open a .scobook package — via AirDrop, the Files app, or double-clicking it — and SCO shows the Incoming Book sheet with the book's details. Add it to a new folder, an existing folder, or choose 'Just Add to Library'. The book arrives with its metadata and reading progress intact."
                        )

                        FeatureRow(
                            icon: "doc.on.doc",
                            title: "Duplicates Are Caught",
                            description:
                                "If the incoming book is already in your library, SCO tells you before anything is imported — choose 'Keep Existing Copy' to skip it, or add the new copy anyway."
                        )
                    }
                }

                // 4c. Maintenance
                ManualSection(
                    title: "Maintenance",
                    icon: "wrench.and.screwdriver",
                    description: "Keep your library catalog healthy — fix issues, back up, and reclaim space."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "checkmark.shield",
                            title: "Library Integrity",
                            description:
                                "The Maintenance tab (wrench icon in the sidebar) scans for problems with the books in your library: potential duplicates, missing metadata, missing cover art, and missing files. Use 'Scan for Missing Files' to re-check that every book's file is still where it should be."
                        )

                        FeatureRow(
                            icon: "trash",
                            title: "Trash & Restore",
                            description:
                                "Every book you delete lands in the Trash section here — with its file too, if you chose to delete that from your device. 'Restore' puts a book back in your library with its metadata, reading progress, and folder memberships intact (and returns its file to where it came from). The 'Keep deleted items' picker sets how long items wait: 7, 30 (the default), or 90 days, or 'Never Delete' to keep them until you clear them yourself — anything past the window is swept away the next time the app launches. 'Empty Trash' and a row's 'Delete Now' are the only actions that remove something for good. A book whose file stayed on your drive also offers 'Delete File from Device', which brings that file into the Trash without changing when the entry purges — and the row checkboxes (with 'Select All') let you restore, delete files for, or permanently delete several books at once."
                        )

                        FeatureRow(
                            icon: "cylinder.split.1x2",
                            title: "Database Tools",
                            description:
                                "The Database section holds 'Back Up…' and 'Restore…' for your library catalog, plus deeper tools: 'Check Database Integrity' verifies the catalog is sound, 'Optimize Database' compacts it for speed, and 'Prune Activity Log' trims old activity entries (older than 30 or 90 days, or clear all)."
                        )

                        FeatureRow(
                            icon: "brain.head.profile",
                            title: "Knowledge Cleanup",
                            description:
                                "'Clean Up Knowledge Base' removes learned entries that no longer match any books, and 'Clear Learned Patterns' resets everything the app has learned from your corrections — use it only if the learning has gone wrong, as it can't be undone."
                        )

                        FeatureRow(
                            icon: "internaldrive",
                            title: "Reclaim Storage",
                            description:
                                "The Storage section shows how much disk space image caches are using. 'Clear Caches' frees that space instantly — covers and page thumbnails are simply re-created as you browse and read."
                        )
                    }
                }

                // 4b. Backups & Feedback
                ManualSection(
                    title: "Backups & Feedback",
                    icon: "lifepreserver",
                    description: "Protect your catalog and help shape the app."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        FeatureRow(
                            icon: "externaldrive.badge.timemachine",
                            title: "Back Up Your Library",
                            description:
                                "In Maintenance → Database, tap 'Back Up…' to save a copy of all your books' metadata, reading progress, folders, and learned data. Keep it somewhere safe like iCloud Drive. The backup is your catalog, not the comic files themselves, so it's a small, quick safety net. To bring a backup back, use 'Restore…' right below it."
                        )

                        FeatureRow(
                            icon: "paperplane.fill",
                            title: "Send Feedback",
                            description:
                                "We're in beta and your input matters. Settings → Feedback & Support → 'Send Feedback' opens an email to our team with your app version and system details attached automatically, so we can reproduce and fix issues quickly. No mail app set up? Copy the address and write from anywhere."
                        )
                    }
                }

                // 4d. Menus & Actions — reference for every right-click menu
                // and toolbar control, mirroring the real in-app labels.
                ManualSection(
                    title: "Menus & Actions",
                    icon: "filemenu.and.selection",
                    description: "Every right-click menu and toolbar control, in one place."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.lg) {
                        // Book right-click menu
                        MenuGroupCard(
                            title: "Book Right-Click Menu",
                            subtitle: "Right-click a cover on Mac, or touch and hold on iPad, for everything you can do to one book.",
                            icon: "book.closed"
                        ) {
                            MenuItemRow(icon: "book.fill", name: "Read",
                                detail: "Open the book in the reader.")
                            MenuItemRow(icon: "info.circle", name: "Show Info",
                                detail: "Open the info panel with the cover, metadata, and file details.")
                            MenuItemRow(icon: "pencil", name: "Edit Metadata",
                                detail: "Change title, series, issue, publisher, and more by hand.")
                            MenuItemRow(icon: "checkmark.square", name: "Select Book",
                                detail: "Enter Select mode with this book already selected — tap more covers to build the selection, then use the toolbar's bulk actions.")
                            MenuItemRow(icon: "folder.badge.plus", name: "Add to Folder ▸",
                                detail: "Add the book to a collection folder (a checkmark marks folders it's already in), or make a new one. When a book is already in a folder, 'Reveal in Folder' jumps the Library there.")
                            MenuItemRow(icon: "folder.badge.minus", name: "Remove from Folder ▸",
                                detail: "Take the book out of a folder it belongs to — shown only when it's in one. Browsing inside a folder adds a direct 'Remove from \"<folder>\"' shortcut. The file itself is never touched.")
                            MenuItemRow(icon: "checkmark.circle", name: "Mark as Read · Mark as Unread",
                                detail: "Flip the read state without opening the book.")
                            MenuItemRow(icon: "bookmark", name: "Add to · Remove from Reading List",
                                detail: "Toggle the book on your Want-to-Read list, shown on the Dashboard.")
                            MenuItemRow(icon: "doc.richtext", name: "Open PDF as Book · Open PDF as Comic",
                                detail: "PDFs only — switch between paged comic reading and reflowable book reading.")
                            MenuItemRow(icon: "ipad.and.arrow.forward", name: "Send to Device…",
                                detail: "Package the book — file, metadata, and reading progress — to AirDrop or save for another device.")
                            MenuItemRow(icon: "network", name: "Fetch from ComicVine/Metron · Fetch Book Metadata",
                                detail: "In its own section near the bottom. Look the book up online and fill in details automatically — your chosen comic source (ComicVine or Metron) for comics, Open Library / Google Books / Hardcover for eBooks. The wording changes to match the item type.")
                            MenuItemRow(icon: "arrow.uturn.backward", name: "Revert [Source] Fetch",
                                detail: "Shown only after a fetch — puts back the details the book had before you fetched. Named for the source that filled the book (Revert Metron Fetch, Revert ComicVine Fetch, Revert Open Library Fetch…).")
                            MenuItemRow(icon: "arrow.clockwise.circle", name: "Regenerate Cover",
                                detail: "Rebuild the cover thumbnail from the file's first page. Lives with the fetch actions.")
                            MenuItemRow(icon: "folder.badge.questionmark", name: "Locate File…",
                                detail: "Shown only when a book's file is missing — point SCO at where the file moved to.")
                            MenuItemRow(icon: "trash", name: "Delete",
                                detail: "Remove the book from your library — it moves to the Trash in Maintenance, where you can restore it. The file on your drive is left untouched.")
                        }

                        // Folder right-click menu
                        MenuGroupCard(
                            title: "Folder Right-Click Menu",
                            subtitle: "Right-click a folder in Folder view to manage the collection.",
                            icon: "folder"
                        ) {
                            MenuItemRow(icon: "books.vertical", name: "Open Books · Open Subfolders",
                                detail: "Show the books this folder holds, or drill into its subfolders.")
                            MenuItemRow(icon: "folder.badge.plus", name: "New Subfolder…",
                                detail: "Create a folder nested inside this one.")
                            MenuItemRow(icon: "arrow.turn.down.right", name: "Move To ▸",
                                detail: "Re-nest this folder under another folder, or move it back to the top level.")
                            MenuItemRow(icon: "pencil", name: "Rename",
                                detail: "Give the collection a new name.")
                            MenuItemRow(icon: "photo.on.rectangle.angled", name: "Set Cover ▸",
                                detail: "Use a picture from Photos or Files, pick one of the books inside, or go back to the automatic book-collage cover.")
                            MenuItemRow(icon: "book", name: "Set Reading Style ▸",
                                detail: "Pin a reading style for every book opened from this folder (see the Folders section).")
                            MenuItemRow(icon: "list.number", name: "Reorder Books…",
                                detail: "Arrange the books in a custom order used by the folder's 'Folder Order' sort.")
                            MenuItemRow(icon: "arrow.up.left.and.arrow.down.right", name: "Set Vertical Zoom",
                                detail: "Remember a zoom level for vertical-scroll reading in this folder.")
                            MenuItemRow(icon: "trash", name: "Delete Folder",
                                detail: "For an empty folder, removes the collection. When it holds books, SCO offers three choices: 'Delete Folder Only' (books stay in your library), 'Delete Folder & Remove Books from App' (books leave the library but their files stay on disk), or 'Delete Folder & Delete Files from Device' — only the last takes files off your device, and those books and files go to the Trash in Maintenance so you can restore them.")
                        }

                        // Reader controls
                        MenuGroupCard(
                            title: "Reader Controls",
                            subtitle: "The floating toolbar in the reader — tap or click the center of the page to show it.",
                            icon: "book.pages"
                        ) {
                            MenuItemRow(icon: "chevron.left", name: "Previous · Next Page",
                                detail: "Step through pages; the arrows flip for right-to-left manga.")
                            MenuItemRow(icon: "minus.magnifyingglass", name: "Smaller · Larger Pages",
                                detail: "Zoom the page in or out.")
                            MenuItemRow(icon: "rectangle.split.2x1", name: "Single Page · Two-Page Spread",
                                detail: "Toggle between one page and a facing-page spread.")
                            MenuItemRow(icon: "arrow.up.left.and.arrow.down.right", name: "Full Screen",
                                detail: "Enter or leave distraction-free full screen.")
                            MenuItemRow(icon: "square.grid.3x3.topleft.filled", name: "Thumbnail Bar",
                                detail: "Show the page-thumbnail strip and move it to another edge.")
                            MenuItemRow(icon: "square.grid.3x3", name: "Show All Pages",
                                detail: "Open the grid of every page to jump anywhere at a glance.")
                            MenuItemRow(icon: "slider.horizontal.below.square.filled.and.square", name: "Reading Style · Configure Reader…",
                                detail: "Switch reading style (single, spread, manga, vertical scroll) and open the reader's own settings.")
                        }

                        // Library toolbar
                        MenuGroupCard(
                            title: "Library Toolbar",
                            subtitle: "The controls across the top of the Library.",
                            icon: "books.vertical"
                        ) {
                            MenuItemRow(icon: "magnifyingglass", name: "Search",
                                detail: "Find books by title, series, or publisher — search always looks across your whole library, even inside a folder.")
                            MenuItemRow(icon: "arrow.up.arrow.down", name: "Sort ▸",
                                detail: "Order by Title (A-Z), Date Added, Recently Modified, Publisher, Publication Year, Rating, or File Size — plus Folder Order while you're inside a folder.")
                            MenuItemRow(icon: "line.3.horizontal.decrease.circle", name: "Filters",
                                detail: "Narrow the grid by read state, format, rating, and more; a dot marks when filters are active.")
                            MenuItemRow(icon: "checkmark.circle", name: "Select",
                                detail: "Enter multi-select for bulk editing, folder changes, sending, or deleting.")
                            MenuItemRow(icon: "square.resize", name: "Cover Size",
                                detail: "Make the covers larger or smaller in the grid.")
                            MenuItemRow(icon: "square.grid.2x2", name: "Grid · List · Publisher · Folder Views",
                                detail: "Switch how the Library is laid out — a cover grid, a detail list, grouped by publisher, or by your folders.")
                        }
                    }
                }

                // 5. Shortcuts
                ManualSection(
                    title: "Keyboard Shortcuts",
                    icon: "keyboard",
                    description: "Navigate quickly with keyboard shortcuts."
                ) {
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        TextField("Search shortcuts...", text: $searchText)
                            .textFieldStyle(.roundedBorder)
                            .padding(.bottom, Spacing.sm)
                        
                        ForEach(filteredShortcuts, id: \.0) { shortcut in
                            HStack {
                                Text(shortcut.0)
                                    .font(Typography.body)
                                    .foregroundColor(TextColors.primary)
                                Spacer()
                                Text(shortcut.1)
                                    .font(.system(.body, design: .monospaced))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(4)
                            }
                            Divider()
                        }
                    }
                }
            }
            .padding(Spacing.xxl)
            .frame(maxWidth: 800)  // Constrain width for readability
        }
        .background(BackgroundColors.primary)
    }
}

// MARK: - Helper Components

private struct ManualSection<Content: View>: View {
    let title: String
    let icon: String
    let description: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.lg) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(AccentColors.primary)
                Text(title)
                    .font(Typography.h2)
                    .foregroundColor(TextColors.primary)
            }

            Text(description)
                .font(Typography.body)
                .foregroundColor(TextColors.secondary)
                .padding(.bottom, Spacing.sm)

            content()
        }
        .padding(Spacing.xl)
        .background(BackgroundColors.secondary)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

private struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.lg) {
            ZStack {
                Circle()
                    .fill(AccentColors.primary.opacity(0.15))
                    .frame(width: 48, height: 48)
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(AccentColors.primary)
            }

            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(title)
                    .font(Typography.h3)
                    .foregroundColor(TextColors.primary)
                Text(description)
                    .font(Typography.bodySmall)
                    .foregroundColor(TextColors.secondary)
                    .lineSpacing(4)
            }
        }
    }
}

private struct MetadataDotLegendRow: View {
    let assetName: String?
    let label: String
    let detail: String

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            Group {
                if let assetName {
                    Image(assetName)
                        .resizable()
                        .scaledToFit()
                } else {
                    // "No tag" state — show a faint dashed placeholder
                    RoundedRectangle(cornerRadius: 3)
                        .strokeBorder(style: StrokeStyle(lineWidth: 1, dash: [2, 2]))
                        .foregroundColor(TextColors.tertiary)
                }
            }
            .frame(width: 18, height: 18)
            .padding(.top, 2)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(Typography.bodySmall.weight(.semibold))
                    .foregroundColor(TextColors.primary)
                Text(detail)
                    .font(Typography.caption)
                    .foregroundColor(TextColors.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

// MARK: - Visual Mockups

private struct ReaderZonesMockup: View {
    var body: some View {
        VStack(spacing: Spacing.sm) {
            Text("Tap Zones Diagram")
                .font(Typography.caption)
                .foregroundColor(TextColors.tertiary)

            HStack(spacing: 0) {
                // Left Zone
                ZStack {
                    Rectangle()
                        .fill(Color.blue.opacity(0.1))
                    VStack {
                        Image(systemName: "arrow.left")
                        Text("15%")
                            .font(.system(size: 10))
                    }
                    .foregroundColor(.blue)
                }
                .frame(width: 50)

                // Center Zone
                ZStack {
                    Rectangle()
                        .fill(Color.gray.opacity(0.05))
                    VStack(spacing: 4) {
                        Image(systemName: "slider.horizontal.3")
                        Text("70% Center Area")
                            .font(.system(size: 12, weight: .medium))
                        Text("Toggles Menus")
                            .font(.system(size: 10))
                    }
                    .foregroundColor(TextColors.secondary)
                }

                // Right Zone
                ZStack {
                    Rectangle()
                        .fill(Color.blue.opacity(0.1))
                    VStack {
                        Image(systemName: "arrow.right")
                        Text("15%")
                            .font(.system(size: 10))
                    }
                    .foregroundColor(.blue)
                }
                .frame(width: 50)
            }
            .frame(height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(BorderColors.subtle, lineWidth: 1)
            )
        }
    }
}

// MARK: - Flow diagram building blocks

/// A single labeled step in a horizontal flow diagram (icon + title + caption).
private struct ManualFlowStep: View {
    let icon: String
    let title: String
    let caption: String
    var tint: Color = AccentColors.primary

    var body: some View {
        VStack(spacing: Spacing.xs) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(tint.opacity(0.12))
                    .frame(width: 56, height: 56)
                Image(systemName: icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(tint)
            }
            Text(title)
                .font(Typography.caption.weight(.semibold))
                .foregroundColor(TextColors.primary)
                .multilineTextAlignment(.center)
            Text(caption)
                .font(.system(size: 10))
                .foregroundColor(TextColors.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
    }
}

/// A small chevron separator between flow steps.
private struct ManualFlowArrow: View {
    var body: some View {
        Image(systemName: "chevron.compact.right")
            .font(.system(size: 20, weight: .semibold))
            .foregroundColor(TextColors.tertiary)
            .padding(.bottom, 24)   // nudge up to align with the step icons
    }
}

/// Wraps a diagram with a small caption label and a subtle bordered card,
/// matching the look of `ReaderZonesMockup`.
private struct ManualDiagramCard<Content: View>: View {
    let caption: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text(caption)
                .font(Typography.caption)
                .foregroundColor(TextColors.tertiary)
            content()
                .padding(Spacing.md)
                .frame(maxWidth: .infinity)
                .background(BackgroundColors.secondary.opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(BorderColors.subtle, lineWidth: 1)
                )
        }
    }
}

// MARK: - Visual Mockups (flows)

/// The Organize staging pipeline: files come in, get detected, are reviewed,
/// then applied into the home library. Explains what "staging" means visually.
private struct OrganizeFlowDiagram: View {
    var body: some View {
        ManualDiagramCard(caption: "How Organize stages a book before it enters your library") {
            HStack(alignment: .top, spacing: 0) {
                ManualFlowStep(
                    icon: "square.and.arrow.down",
                    title: "1 · Add",
                    caption: "Drop or Scan Folder"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "sparkles",
                    title: "2 · Detect",
                    caption: "Publisher · Series · Issue"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "checklist",
                    title: "3 · Review",
                    caption: "Fix anything wrong"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "checkmark.circle.fill",
                    title: "4 · Apply",
                    caption: "Filed into Home Library",
                    tint: .green
                )
            }
        }
    }
}

/// How the Send to Device flow packages and moves a book between machines.
private struct SendToDeviceDiagram: View {
    var body: some View {
        ManualDiagramCard(caption: "What travels when you Send to Device") {
            HStack(alignment: .top, spacing: 0) {
                ManualFlowStep(
                    icon: "desktopcomputer",
                    title: "This Mac",
                    caption: "Pick a book"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "shippingbox.fill",
                    title: ".scobook",
                    caption: "File + metadata + progress"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "dot.radiowaves.right",
                    title: "AirDrop",
                    caption: "or save to Files"
                )
                ManualFlowArrow()
                ManualFlowStep(
                    icon: "ipad.and.arrow.forward",
                    title: "iPad",
                    caption: "Incoming Book sheet",
                    tint: .green
                )
            }
        }
    }
}

/// The auto-filing folder tree the home library builds for each confirmed book,
/// contrasted with user Folders (collections) that never move files.
private struct LibraryFolderTreeDiagram: View {
    private struct TreeRow: View {
        let indent: Int
        let icon: String
        let iconColor: Color
        let text: String
        let note: String?

        var body: some View {
            HStack(spacing: Spacing.xs) {
                if indent > 0 {
                    Spacer().frame(width: CGFloat(indent) * 20)
                }
                Image(systemName: icon)
                    .font(.system(size: 13))
                    .foregroundColor(iconColor)
                    .frame(width: 18)
                Text(text)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(TextColors.primary)
                if let note {
                    Text(note)
                        .font(.system(size: 10))
                        .foregroundColor(TextColors.tertiary)
                }
                Spacer(minLength: 0)
            }
        }
    }

    var body: some View {
        ManualDiagramCard(caption: "How your Home Library files a confirmed book on disk") {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                TreeRow(indent: 0, icon: "house.fill", iconColor: AccentColors.primary,
                        text: "Home Library", note: "the folder you chose")
                TreeRow(indent: 1, icon: "building.2.fill", iconColor: .orange,
                        text: "Marvel Comics", note: "← Publisher")
                TreeRow(indent: 2, icon: "books.vertical.fill", iconColor: .blue,
                        text: "Amazing Spider-Man", note: "← Series")
                TreeRow(indent: 3, icon: "doc.fill", iconColor: TextColors.secondary,
                        text: "Amazing Spider-Man #001 (2025).cbz", note: nil)

                Divider().padding(.vertical, 2)

                HStack(alignment: .top, spacing: Spacing.xs) {
                    Image(systemName: "info.circle")
                        .font(.system(size: 11))
                        .foregroundColor(TextColors.tertiary)
                        .padding(.top, 1)
                    Text("Your own **Folders** (like \"Currently Reading\") are collections — they group books without moving or renaming any files.")
                        .font(.system(size: 10))
                        .foregroundColor(TextColors.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }
}

// MARK: - Menu reference row

/// One entry in the menu-reference tables: the menu item's icon + name and a
/// short description of what it does.
private struct MenuItemRow: View {
    let icon: String
    let name: String
    let detail: String

    var body: some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 13))
                .foregroundColor(AccentColors.primary)
                .frame(width: 20)
                .padding(.top, 1)
            VStack(alignment: .leading, spacing: 1) {
                Text(name)
                    .font(Typography.bodySmall.weight(.semibold))
                    .foregroundColor(TextColors.primary)
                Text(detail)
                    .font(Typography.caption)
                    .foregroundColor(TextColors.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }
}

/// A titled group of menu items inside the "Menus & Actions" section.
private struct MenuGroupCard<Content: View>: View {
    let title: String
    let subtitle: String
    let icon: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AccentColors.primary)
                VStack(alignment: .leading, spacing: 1) {
                    Text(title)
                        .font(Typography.h3)
                        .foregroundColor(TextColors.primary)
                    Text(subtitle)
                        .font(Typography.caption)
                        .foregroundColor(TextColors.secondary)
                }
            }
            VStack(alignment: .leading, spacing: Spacing.sm) {
                content()
            }
        }
        .padding(Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(BackgroundColors.secondary.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(BorderColors.subtle, lineWidth: 1)
        )
    }
}

#Preview {
    UserManualView()
}
