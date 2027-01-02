import AppKit
import FinderSync
import os

struct Place: Decodable {
    let id: String
    let label: String
    let group: String
    let folders: Bool
    let most: UInt64
}

struct Places: Decodable {
    let places: [Place]
}

struct Order: Encodable {
    var to = ""
    let files: [String]
}

private let log = Logger(subsystem: "io.github.SteveBenner.BloodType", category: "finder")

enum Line {
    static func socketPath() -> String? {
        var room = [CChar](repeating: 0, count: 1024)
        guard confstr(_CS_DARWIN_USER_DIR, &room, room.count) > 0 else { return nil }
        let parts = String(cString: room).split(separator: "/")
        guard let own = parts.lastIndex(of: "0"), own > 0 else { return nil }
        return "/private/" + parts[..<own].joined(separator: "/").replacingOccurrences(of: "private/", with: "") + "/T/blood-type/blood-type.sock"
    }

    static func ask(_ word: String, wait: Int) -> String? {
        guard let path = socketPath() else { return nil }
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        let bytes = Array(path.utf8)
        guard bytes.count < MemoryLayout.size(ofValue: address.sun_path) else { return nil }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: bytes) }
        let line = socket(AF_UNIX, SOCK_STREAM, 0)
        guard line >= 0 else { return nil }
        defer { close(line) }
        var limit = timeval(tv_sec: wait / 1000, tv_usec: Int32(wait % 1000) * 1000)
        var quiet: Int32 = 1
        setsockopt(line, SOL_SOCKET, SO_RCVTIMEO, &limit, socklen_t(MemoryLayout<timeval>.size))
        setsockopt(line, SOL_SOCKET, SO_SNDTIMEO, &limit, socklen_t(MemoryLayout<timeval>.size))
        setsockopt(line, SOL_SOCKET, SO_NOSIGPIPE, &quiet, socklen_t(MemoryLayout<Int32>.size))
        let joined = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { connect(line, $0, socklen_t(MemoryLayout<sockaddr_un>.size)) }
        }
        guard joined == 0 else {
            let code = errno
            if code != ENOENT && code != ECONNREFUSED { log.error("BloodType could not be reached: error \(code)") }
            return nil
        }
        var rest = Array((word + "\n").utf8)[...]
        while !rest.isEmpty {
            let sent = rest.withUnsafeBytes { write(line, $0.baseAddress, $0.count) }
            guard sent > 0 else { return nil }
            rest = rest.dropFirst(sent)
        }
        var got = Data()
        var part = [UInt8](repeating: 0, count: 8192)
        while got.count < 65_536 {
            let count = read(line, &part, part.count)
            guard count > 0 else { return nil }
            got.append(contentsOf: part[0..<count])
            if let end = got.firstIndex(of: 10) { return String(decoding: got[..<end], as: UTF8.self) }
        }
        return nil
    }
}

@objc(FinderMenu)
final class FinderMenu: FIFinderSync {
    private var places: [Place] = []
    private let work = DispatchQueue(label: "io.github.SteveBenner.BloodType.Finder")

    override init() {
        super.init()
        FIFinderSyncController.default().directoryURLs = [URL(fileURLWithPath: "/")]
        let answer = Line.ask("places", wait: 600)
        log.notice("Finder menu started, places read: \(answer != nil, privacy: .public)")
    }

    private func chosen() -> [URL] { FIFinderSyncController.default().selectedItemURLs() ?? [] }

    private func fits(_ place: Place, _ files: [URL]) -> Bool {
        files.allSatisfy { file in
            let facts = try? file.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey])
            if !place.folders && (facts?.isDirectory ?? file.hasDirectoryPath) { return false }
            guard place.most > 0, let size = facts?.fileSize else { return true }
            return size > 0 && UInt64(size) <= place.most
        }
    }

    override func menu(for kind: FIMenuKind) -> NSMenu? {
        let files = chosen()
        guard kind == .contextualMenuForItems, !files.isEmpty else { return nil }
        if let said = Line.ask("places", wait: 600), let found = try? JSONDecoder().decode(Places.self, from: Data(said.utf8)) { places = found.places }
        let list = NSMenu(title: "")
        for (number, place) in places.enumerated() where fits(place, files) {
            let item = NSMenuItem(title: place.label, action: #selector(send(_:)), keyEquivalent: "")
            item.tag = number
            list.addItem(item)
        }
        if list.numberOfItems > 0 { list.addItem(.separator()) }
        list.addItem(NSMenuItem(title: "Choose in BloodType…", action: #selector(choose(_:)), keyEquivalent: ""))
        let top = NSMenuItem(title: "Send via BloodType", action: nil, keyEquivalent: "")
        top.submenu = list
        let menu = NSMenu(title: "")
        menu.addItem(top)
        return menu
    }

    @objc func send(_ item: NSMenuItem) {
        guard places.indices.contains(item.tag) else { return }
        tell("send", Order(to: places[item.tag].id, files: chosen().map(\.path)))
    }

    @objc func choose(_ item: NSMenuItem) { tell("load", Order(files: chosen().map(\.path))) }

    private func tell(_ verb: String, _ order: Order) {
        guard !order.files.isEmpty, let data = try? JSONEncoder().encode(order) else { return }
        let word = "\(verb) \(String(decoding: data, as: UTF8.self))"
        let app = Bundle.main.bundleURL.deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        work.async {
            for turn in 0..<100 {
                let answer = Line.ask(word, wait: 3000)
                if let answer, answer != "wait" {
                    if answer != "ok" { log.error("BloodType did not take the files: \(answer)") }
                    return
                }
                if turn == 0 && answer == nil { NSWorkspace.shared.openApplication(at: app, configuration: NSWorkspace.OpenConfiguration()) }
                usleep(150_000)
            }
            log.error("BloodType did not answer in time")
        }
    }
}
