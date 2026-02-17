//
//  ContentView.swift
//  myBar
//
//  Created by Jarrett Melnick on 2/16/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var Bottles: [Bottle]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(Bottles) { Bottle in
                    NavigationLink {
                        Text("Bottle at \(Bottle.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                    } label: {
                        Text(Bottle.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                    }
                }
                .onDelete(perform: deleteBottles)
            }
            .toolbar {
                ToolbarBottle(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarBottle {
                    Button(action: addBottle) {
                        Label("Add Bottle", systemImage: "plus")
                    }
                }
            }
        } detail: {
            Text("Select an Bottle")
        }
    }

    private func addBottle() {
        withAnimation {
            let newBottle = Bottle(timestamp: Date())
            modelContext.insert(newBottle)
        }
    }

    private func deleteBottles(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(Bottles[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Bottle.self, inMemory: true)
}
