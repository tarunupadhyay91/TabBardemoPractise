//
//  SongView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct SongView: View {
    var obj:Song
    @ObservedObject var vmObj: SongVM
    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: obj.url)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                Image("song")
                    .resizable()
                    .scaledToFit()
            }
            .frame(width: 72, height: 72)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 8) {
                Text(obj.title)
                    .font(.headline)
                    .foregroundStyle(.blue)
                Text(obj.title)
                    .font(.subheadline)
                    .foregroundStyle(.blue.opacity(0.7))
            }

            Spacer(minLength: 0)

            Button {
                vmObj.toggleFavourite(obj)
            } label: {
                Image(systemName: vmObj.isFavourite(obj) ? "heart.fill" : "heart")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(.pink)
            }
            .accessibilityLabel(vmObj.isFavourite(obj) ? "Remove from favourites" : "Add to favourites")
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.08))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.white.opacity(0.12), lineWidth: 1)
                }
        }
    }
}

//#Preview {
//    SongView(obj: Song)
//}
