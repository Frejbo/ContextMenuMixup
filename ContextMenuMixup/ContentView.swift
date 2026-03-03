//
//  ContentView.swift
//  TestAlert
//
//  Created by Frej Hellsten on 2026-03-02.
//

import SwiftUI

/// This proves an issue where contextMenues can get mixed up when switching between them.
/// Issue: In my app (not this project), long pressing one item and then another can cause the wrong context menu to appear.
/// I have tried to reproduce the issue here, but I only got halfway. Here, it corrects itself with a fade animation after a second or so, but only in preview. In my app, the issue is on simulator as well.
/// To reproduce, run the preview and long press each item back and forth (one, close, two, close, one, close... repeat a few times and the issue should start appearing.
///
/// While I did not manage to reproduce it just as it is in my app, at least this is something.
/// In my app:
/// - It occurs on simulator as well
/// - It rarely corrects itself, the issue will be there until I close the menu.

enum Item: String, Identifiable, CaseIterable {
    case one, two

    var id: String {
        self.rawValue
    }

    var title: String {
        switch self {
        case .one: "FIRST"
        case .two: "SECOND"
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            // The issue seems to be related to them being in a ForEach loop.
            ForEach(Item.allCases) { item in
                Text("\(item.rawValue), id: \(item.id)")
                    .padding()
                    .contextMenu {
                        // It also seems to be related to buttons
                        Button {
                            // Do something...
                        } label: {
                            Text(item.title)
                        }
                    }
                    // Adding the id seems to improve it, but not solve it completely.
                    // I have to switch between them more times before the issue occurs
                    .id(item.id)
            }
        }
    }
}

#Preview {
    ContentView()
}
