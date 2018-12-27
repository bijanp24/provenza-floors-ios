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
        
        let storage = Storage.storage()
        let storageReference = storage.reference()
        let collectionsJsonReference = storageReference.child(filePath)
        
        collectionsJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
            guard let jsonRawData = jsonRawDataOptional else {
                Logger.log("Error unwrapping raw json data. Nothing to do!")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            onResult(DataResult(data: jsonRawData, isSuccess: true))
        }
    }
    
    func getCollectionsFromFile(filePath: String, onResult: @escaping (DataResult<Data>) -> Void) {
        
    }
    
    func savedCollectionsToFile(fileData: Data, onResult: @escaping (DataResult<Void>) -> Void) {
        
    }
    
    func serializeCollectionsToMemory(fileData: Data, onResult: @escaping (DataResult<Void>) -> Void) {
        
    }
    
    
}
