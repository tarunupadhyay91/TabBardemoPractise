//
//  Song.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//

//struct Song:Codable,Identifiable {
//    let name:String
//    let singerName:String
//    let id: Int
//    let url:String
//    var isFavourite: Bool = false
//}

struct Song:Codable,Identifiable {
    let id:Int
    let title:String
    let url:String
    let thumbnailUrl:String
}
