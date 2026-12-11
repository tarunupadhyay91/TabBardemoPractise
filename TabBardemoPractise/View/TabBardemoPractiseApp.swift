//
//  TabBardemoPractiseApp.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

@main
struct TabBardemoPractiseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(delegate: networkManager())
        }
    }
}
