//
//  SongView.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import SwiftUI

struct SongView: View {
    var obj:Song
    @State private var imagename = "heart"
    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: "")) { image in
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
                Text(obj.name)
                    .font(.headline)
                    .foregroundStyle(.blue)
                Text(obj.singerName)
                    .font(.subheadline)
                    .foregroundStyle(.blue.opacity(0.7))
            }

            Spacer(minLength: 0)

            Button {
                imagename = "heart.fill"
            } label: {
                Image(systemName: $imagename.wrappedValue)
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(.pink)
            }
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
