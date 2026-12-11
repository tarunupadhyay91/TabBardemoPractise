//
//  networkManager.swift
//  TabBardemoPractise
//
//  Created by Harish Upadhyay on 08/12/26.
//
import Combine
import Foundation
protocol apiCalling:AnyObject{
    func getApiData<T:Decodable>(url:URL,dataTpe:T.Type)->AnyPublisher<T, Error>
}

class networkManager:apiCalling{
    func getApiData<T:Decodable>(url: URL, dataTpe: T.Type) -> AnyPublisher<T, any Error>{
        
        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    
    
}
