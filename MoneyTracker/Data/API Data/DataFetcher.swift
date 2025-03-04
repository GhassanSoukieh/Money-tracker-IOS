//
//  DataFetcher.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-03-02.
//

import Foundation


class DataFetcher {
    static func fetchData<T: Decodable>(from urlString: String) async throws -> T {
        guard let url = URL(string: urlString) else {
            print ("Error, The url is not valid \n" + urlString)
            return try! JSONDecoder().decode(T.self, from: Data())
        }
        if let data = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do {
                let result = try decoder.decode (T.self, from: data.0)
                return result
            }catch {
                print (error)
            }
        }
        return try! JSONDecoder().decode(T.self, from: Data())
    }

}
