//
//  HomeView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var vmObj: SongVM

    var body: some View {
        ZStack {
            AppBackground()

            List(vmObj.songArray) { item in
                SongView(obj: item, vmObj: vmObj)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .scrollContentBackground(.hidden)
        }
    }
}
