//
//  ContentView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

enum AppTab: String, CaseIterable {
    case home = "Home"
    case profile = "My Profile"
    case Favourites = "Favourites"
    case settings = "Settings"
}

struct AppBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color(red: 0.035, green: 0.055, blue: 0.13),
                Color(red: 0.10, green: 0.12, blue: 0.27),
                Color(red: 0.025, green: 0.16, blue: 0.23)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}


struct ContentView: View {
    @State private var selectedTab:AppTab = .home
    @State private var searchString:String = ""
    @StateObject private var VMObj:SongVM
    
    init(delegate:apiCalling) {
        
        _VMObj = StateObject(wrappedValue: SongVM(delegate: delegate))
    }
    
    var body: some View {
        ZStack {
           // AppBackground()

            NavigationStack {
                VStack(){
                    manualTab
                }
                .background(.clear)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        VStack(spacing: 2) {
                            Text("Good Evening")
                                .font(.title)
                                .foregroundStyle(.black)
                            
                            Text(selectedTab.rawValue)
                                .font(.title)
                                .foregroundStyle(.cyan)
                        }
                    }
                    
                }
            }
            .task {
                VMObj.getAllData()
            }
        }
        .preferredColorScheme(.light)
    }
    
    private var manualTab:some View {
        TabView(selection: $selectedTab){
            HomeView(vmObj: VMObj)
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(AppTab.home)
            
            
            Text("Profile Screen")
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(AppTab.profile)
            
            Text("Settings Screen")
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(AppTab.settings)
            
            
            FavouriteView(vmObj: VMObj)
                .tabItem {
                    Label("Favourites", systemImage: "heart")
                }
                .tag(AppTab.Favourites)
        }
        .background(.clear)
    }
}

#Preview {
    ContentView(delegate: networkManager())
}

