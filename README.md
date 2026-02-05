# LSTree

A visual disk space analyzer for macOS that displays directory structures in a tree view with size information.
[中文文档](#中文文档)

## Features

- 📁 **Tree View** - Hierarchical display of directories and files
- 📊 **Size Analysis** - Shows disk space usage for each item, sorted by size
- 🔍 **Search & Filter** - Quickly find files and folders by name
- 👁️ **Hidden Files** - Option to include or exclude hidden files
- 🗑️ **Delete Files** - Move files to Trash directly from the app
- 📋 **Context Menu** - Reveal in Finder, copy path, delete
- 💾 **Export Report** - Export scan results as a text report
- ⚡ **Real-time Progress** - Live scanning progress with cancel support
- 🔄 **Remember Last Directory** - Automatically restores your last scanned location

## Screenshots

![LSTree Screenshot](screenshot.png)

## Requirements

- macOS 14.0 or later

## Installation

### Download

Download the latest DMG from [Releases](https://github.com/yourusername/LSTree/releases).

### Build from Source

```bash
git clone https://github.com/yourusername/LSTree.git
cd LSTree
swift build -c release

