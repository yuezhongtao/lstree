import Foundation

final class DirectoryScanner: Sendable {

    func scan(url: URL, includeHidden: Bool, progress: @Sendable @escaping (FileNode) -> Void) -> FileNode {
        if let root = buildNode(url: url, includeHidden: includeHidden, progress: progress) {
            return root
        }
        return FileNode(url: url, isDirectory: true, size: 0, children: [])
    }

    private func buildNode(url: URL, includeHidden: Bool, progress: @Sendable @escaping (FileNode) -> Void) -> FileNode? {
        let values = try? url.resourceValues(forKeys: [.isDirectoryKey, .isHiddenKey])
        let isDirectory = values?.isDirectory ?? false
        let isHidden = values?.isHidden ?? false

        if !includeHidden && isHidden {
            return nil
        }

        if !isDirectory {
            let size = (try? url.resourceValues(forKeys: [.totalFileAllocatedSizeKey, .fileAllocatedSizeKey]))
                .flatMap { $0.totalFileAllocatedSize ?? $0.fileAllocatedSize }
            let node = FileNode(url: url, isDirectory: false, size: UInt64(size ?? 0), children: nil)
            progress(node)
            return node
        }

        let contents = (try? FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: [.isDirectoryKey, .isHiddenKey, .totalFileAllocatedSizeKey, .fileAllocatedSizeKey], options: [.skipsPackageDescendants])) ?? []
        var children: [FileNode] = []
        var totalSize: UInt64 = 0

        for item in contents {
            guard let child = buildNode(url: item, includeHidden: includeHidden, progress: progress) else {
                continue
            }
            children.append(child)
            totalSize += child.size
        }

        let sortedChildren = children.sorted { $0.size > $1.size }
        let node = FileNode(url: url, isDirectory: true, size: totalSize, children: sortedChildren.isEmpty ? nil : sortedChildren)
        progress(node)
        return node
    }
}
