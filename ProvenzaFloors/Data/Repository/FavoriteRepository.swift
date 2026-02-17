//
//  FavoriteRepository.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class FavoriteRepository {
    
    func getFavoriteDataFromLocalData(onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let favoritesDataURL = documentsURL.appendingPathComponent(Constants.FAVORITES_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            let data = try Data(contentsOf: favoritesDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            Logger.log("Failed to getFavoriteDataFromLocalData with error \(error)")
        }
    }
    
    func saveFavoriteDataToJsonFile(data: Data, onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let favoritesDataURL = documentsURL.appendingPathComponent(Constants.FAVORITES_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            try data.write(to: favoritesDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: data, isSuccess: false))
            Logger.log("Failed to saveFavoritesDataToJson with error \(error)")
        }
    }

    
    func serializeFavoritesData(data: Data) -> FavoriteResponse {
        do {
            return try JSONDecoder().decode(FavoriteResponse.self, from: data)
        } catch {
            Logger.log("Failed to decode FavoriteResponse: \(error)")
            return FavoriteResponse()
        }
    }
}
