//
//  FavouriteView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct FavouriteView: View {
    @StateObject var vmObj:SongVM
    var body: some View {
        ZStack {
            AppBackground()

            List(vmObj.songArray) { item in
                SongView(obj: item)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .scrollContentBackground(.hidden)
        }
    }
}

//#Preview {
//    FavouriteView(vmObj: <#SongVM#>)
//}
