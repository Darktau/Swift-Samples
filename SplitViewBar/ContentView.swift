//
//  ContentView.swift
//  SplitViewBar
//
//  Created by Sergey Tristan on 06.07.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var columnVisibility:NavigationSplitViewVisibility = .all
    @State private var detailRect:CGRect = .zero
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            List {
                Text("Sidebar menu one")
                Text("Sidebar menu two")
            }
             .navigationSplitViewColumnWidth(min: 350, ideal: 350, max: 420)
        } detail: {
            NavigationStack {
                List {
                    NavigationLink {
                        Color.green.ignoresSafeArea()
                    } label: {
                        Text("Green screen")
                    }
                    NavigationLink {
                        Color.blue.ignoresSafeArea()
                    } label: {
                        Text("Blue screen")
                    }
                }
            }
            .measureColumn($detailRect)
        }
        .navigationSplitViewStyle(.automatic)
        .detailsBar(detailRect: $detailRect, columnVisibility: $columnVisibility) {
            HStack {
                Spacer()
                Text("Bottom bar content")
                Spacer()
            }
            .frame(height: 44)
            .glassEffect(.regular, in: .capsule)
            .padding()
           
        }
    }
}

#Preview {
    ContentView()
}
