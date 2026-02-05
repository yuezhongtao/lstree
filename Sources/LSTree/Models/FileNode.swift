import Foundation

struct FileNode: Identifiable, Hashable, Sendable {
    let id = UUID()
    let url: URL
    let isDirectory: Bool
    var size: UInt64
    var children: [FileNode]?

    var name: String {
        url.lastPathComponent.isEmpty ? url.path : url.lastPathComponent
    }

    var sizeDescription: String {
        ByteCountFormatter.string(fromByteCount: Int64(size), countStyle: .file)
    }
}
