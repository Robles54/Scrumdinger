//
//  ScrumView.swift
//  Scrumdinger
//
//  Created by Christopher Robles on 12/21/26.
//

import SwiftUI
import ThemeKit

struct ScrumView: View {
    let scrums: [DailyScrum]
    
    var body: some View {
        List (scrums) { scrum in
            CardView(scrum: scrum)
                .listRowBackground(scrum.theme.mainColor)
        }
    }
}

#Preview {
    ScrumView(scrums: DailyScrum.sampleData)
}
