//
//  ScrumView.swift
//  Scrumdinger
//
//  Created by Christopher Robles on 12/21/26.
//

import SwiftUI
import ThemeKit

struct ScrumView: View {
    @Binding var scrums: [DailyScrum]

    var body: some View {
        NavigationStack {
            List($scrums) { $scrum in
                NavigationLink(destination: DetailView(scrum: $scrum)) {
                    CardView(scrum: $scrum.wrappedValue)
                }
                .listRowBackground($scrum.wrappedValue.theme.mainColor)
            }
            .navigationTitle("Daily Scrums")
            .toolbar {
                Button(action: {}) {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("New Scrum")
            }
        }
    }
}

#Preview {
    @Previewable @State var scrums = DailyScrum.sampleData
    ScrumView(scrums: $scrums)
}
