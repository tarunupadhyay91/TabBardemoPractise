//
//  SongVM.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

import Combine
import Foundation

class SongVM:ObservableObject {
    @Published var songArray = [Song]()
    @Published private(set) var favouriteSongs = [Song]()
    private var cancellable = Set<AnyCancellable>()
     var delegate:apiCalling
    
    init( delegate: apiCalling) {
        self.delegate = delegate
    }

    func isFavourite(_ song: Song) -> Bool {
        favouriteSongs.contains { $0.id == song.id }
    }

    func toggleFavourite(_ song: Song) {
        if let index = favouriteSongs.firstIndex(where: { $0.id == song.id }) {
            favouriteSongs.remove(at: index)
        } else {
            favouriteSongs.append(song)
        }
    }
    
    func getAllData(){
        delegate.getApiData(url: URL(string: "https://jsonplaceholder.typicode.com/photos")!, dataTpe: [Song].self)
            .sink { completion in
                print("")
            } receiveValue: { songs in
                self.songArray = songs
            }
            .store(in: &cancellable)


    }
    
}
