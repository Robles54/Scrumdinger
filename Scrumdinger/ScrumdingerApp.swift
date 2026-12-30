//
//  ScrumdingerApp.swift
//  Scrumdinger
//
//  Created by Christopher Robles on 10/27/26.
//

import SwiftUI

@main
struct ScrumdingerApp: App {
    @State private var scrums = DailyScrum.sampleData
    
    var body: some Scene {
        WindowGroup {
            ScrumView(scrums: $scrums)
        }
    }
}
