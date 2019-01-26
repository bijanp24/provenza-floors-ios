//
//  CollectionsRepository.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase

class CollectionsRepository {
    
    func getCollectionsFromServer(filePath: String, onResult: @escaping (DataResult<Data>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get collections")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        Logger.log("fetching collections from server using the remote path \(filePath)")
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let collectionsJsonReference = storageReference.child(filePath)
        
        collectionsJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
            if let error = fetchErrorOptional {
                Logger.log("Error occurred during getData with description \(error)")
                onResult(DataResult(data: nil, isSuccess: false))
            }
            
            guard let jsonRawData = jsonRawDataOptional else {
                Logger.log("Error unwrapping raw json data. Nothing to do!")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            onResult(DataResult(data: jsonRawData, isSuccess: true))
        }
    }
    
    func saveProductsDataToJsonFile(data: Data, onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let productsDataURL = documentsURL.appendingPathComponent(Constants.PRODUCTS_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            try data.write(to: productsDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: data, isSuccess: false))
            Logger.log("Failed to saveProductsDataToJson with error \(error)")
        }
    }
    
    func getProductDataFromLocalData(onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let productsDataURL = documentsURL.appendingPathComponent(Constants.PRODUCTS_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            let data = try Data(contentsOf: productsDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            Logger.log("Failed to getProductsDataFromLocalData with error \(error)")
        }
    }
    
    func serializeProductsData(data: Data) -> ProductResponse {
        return ProductResponse(jsonMapOptional: JsonUtil.getJsonMap(rawData: data))
    }
    
    func getCollectionsFromFile(filePath: String, onResult: @escaping (DataResult<Data>) -> Void) {
        
    }
    
    func saveCollectionsToFile(fileData: Data, onResult: @escaping (DataResult<Void>) -> Void) {
        
    }
    
    func serializeCollectionsToMemory(fileData: Data, onResult: @escaping (DataResult<Void>) -> Void) {
        
    }
    
    
}
