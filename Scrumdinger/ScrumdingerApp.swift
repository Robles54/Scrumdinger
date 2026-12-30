//
//  ScrumdingerApp.swift
//  Scrumdinger
//
//  Created by Christopher Robles on 10/27/26.
//

import SwiftUI

@main
struct ScrumdingerApp: App {
    var body: some Scene {
        WindowGroup {
            ScrumView(scrums: DailyScrum.sampleData)
        }
    }
}
