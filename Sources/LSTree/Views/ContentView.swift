import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MainViewModel()

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Button("选择目录") {
                    viewModel.pickFolder()
                }
                .font(.title2)
                .controlSize(.large)
                .keyboardShortcut("o", modifiers: [.command])

                Toggle("显示隐藏文件", isOn: $viewModel.includeHidden)
                    .font(.title3)
                    .onChange(of: viewModel.includeHidden) {
                        if let url = viewModel.selectedURL {
                            viewModel.scan(url: url)
                        }
                    }

                Spacer()

                Text(viewModel.selectedURL?.path ?? "未选择目录")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            if viewModel.isScanning {
                HStack {
                    ProgressView()
                    Text(viewModel.statusText)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            Divider()

            List {
                if let root = viewModel.rootNode {
                    FileNodeRowView(node: root)
                } else {
                    Text("请选择一个目录进行扫描")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }
            .listStyle(.inset)
        }
        .padding()
        .frame(minWidth: 720, minHeight: 520)
    }
}
struct FileNodeRowView: View {
    let node: FileNode
    @State private var isExpanded = false
    
    var body: some View {
        if node.isDirectory {
            DisclosureGroup(isExpanded: $isExpanded) {
                if isExpanded, let children = node.children {
                    ForEach(children) { child in
                        FileNodeRowView(node: child)
                    }
                }
            } label: {
                nodeLabel
            }
        } else {
            nodeLabel
        }
    }
    
    private var nodeLabel: some View {
        HStack {
            Image(systemName: node.isDirectory ? "folder.fill" : "doc")
                .foregroundStyle(node.isDirectory ? .blue : .secondary)
            Text(node.name)
                .font(.body)
            Spacer()
            Text(node.sizeDescription)
                .font(.body)
                .foregroundStyle(.secondary)
        }
    }
}

