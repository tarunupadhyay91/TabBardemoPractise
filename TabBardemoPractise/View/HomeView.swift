//
//  HomeView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            AppBackground()

            Text("HomeView")
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    HomeView()
}
