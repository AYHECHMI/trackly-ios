//
//  OrdersView.swift
//  trackly
//
//  Created by Aymen HECHMI on 1/9/2026.
//


import SwiftUI

struct OrdersView: View {

    @State
    private var viewModel: OrdersViewModel

    init(viewModel: OrdersViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Mes commandes")
        }
        .task {
            print("✅ OrdersView apparaît")
            await viewModel.loadOrders()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
                
            case .idle:
                Text("Initialisation...")
                
            case .loading:
                ProgressView("Chargement...")
                
            case let .loaded(orders):
                List(orders) { order in
                    Text("Commande #\(order.reference)")
                }
                
            case let .error(message):
                ContentUnavailableView {
                    Label(
                        "Une erreur est survenue",
                        systemImage: "wifi.exclamationmark"
                    )
                } description: {
                    Text(message)
                } actions: {
                    Button("Réessayer") {
                        Task {
                            await viewModel.loadOrders()
                        }
                    }
                }
        }
    }
}
