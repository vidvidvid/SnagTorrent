import SwiftUI
import XCTest
@testable import SnagTorrent

final class RowHostingTests: XCTestCase {
    @MainActor
    func testActionsAndDetailsLayoutWithoutWindowEnvironment() async throws {
        // SwiftUI can lay out recycled cells after they lose their parent environment.
        let torrent = try JSONDecoder().decode(TorrentSummary.self, from: Data("""
        {"id":1,"name":"Sample","info_hash":"ab","state":"paused",
         "progress_bytes":50,"total_bytes":100,"download_speed":0,"upload_speed":0,
         "output_folder":"/tmp","files":[{"path":"sample.mp4","length":100}]}
        """.utf8))
        let store = TorrentStore()
        let actions = NSHostingView(rootView: RowActions(store: store, torrent: torrent, requestDelete: { _ in }))
        let details = NSHostingView(rootView: InspectorView(store: store, torrent: torrent))

        XCTAssertGreaterThan(actions.fittingSize.width, 0)
        XCTAssertGreaterThan(details.fittingSize.height, 0)
    }
}
