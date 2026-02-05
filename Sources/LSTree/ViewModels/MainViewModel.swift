import Foundation
import SwiftUI

@MainActor
final class MainViewModel: ObservableObject {
    @Published var rootNode: FileNode?
    @Published var isScanning = false
    @Published var includeHidden = false
    @Published var statusText: String = ""
    @Published var selectedURL: URL?

    private let scanner = DirectoryScanner()

    func pickFolder() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.prompt = "Scan"

        if panel.runModal() == .OK {
            selectedURL = panel.url
            if let url = panel.url {
                scan(url: url)
            }
        }
    }

    func scan(url: URL) {
        isScanning = true
        statusText = "Scanning..."
        rootNode = nil

        let includeHidden = includeHidden
        let scanner = scanner
        Task.detached(priority: .userInitiated) {
            let node = scanner.scan(url: url, includeHidden: includeHidden) { _ in }
            await MainActor.run {
                self.rootNode = node
                self.isScanning = false
                self.statusText = "Completed"
            }
        }
    }
}
