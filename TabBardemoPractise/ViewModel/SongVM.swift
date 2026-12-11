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
    private var cancellable = Set<AnyCancellable>()
    
    func getAllData(){
        for i in 0..<20 {
            let songObj = Song(name: "\(i)", singerName: "Singer name \(i)", id: i, url: "")
            songArray.append(songObj)
        }
    }
    
}
