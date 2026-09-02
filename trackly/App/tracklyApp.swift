//
//  tracklyApp.swift
//  trackly
//
//  Created by Aymen HECHMI on 30/8/2026.
//

import SwiftUI

@main
struct tracklyApp: App {

    private let container = AppContainer(useMock: false)

    var body: some Scene {
        WindowGroup {
            OrdersView(
                viewModel: container.makeOrdersViewModel()
            )
        }
    }
}
