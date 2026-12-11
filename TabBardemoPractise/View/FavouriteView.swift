//
//  FavouriteView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct FavouriteView: View {
    @ObservedObject var vmObj:SongVM
    var body: some View {
        ZStack {
            AppBackground()

            List(vmObj.favouriteSongs) { item in
                SongView(obj: item, vmObj: vmObj)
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
