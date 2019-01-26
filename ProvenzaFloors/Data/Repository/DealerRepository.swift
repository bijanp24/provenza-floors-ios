//
//  DealerRepository.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase

class DealerRepository {
    
    func getDealersJsonFileFromServer(serverFilePath: String, onResult: @escaping(DataResult<Data>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get dealers json file from server")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        Logger.log("fetching dealers from server using the remote path \(serverFilePath)")
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let dealerJsonReference = storageReference.child(serverFilePath)
        
        dealerJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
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
    
    func getDealerDataFromLocalData(onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let dealersDataURL = documentsURL.appendingPathComponent(Constants.DEALER_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            let data = try Data(contentsOf: dealersDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            Logger.log("Failed to getDealerDataFromLocalData with error \(error)")
        }
    }
    
    func saveDealersDataToJsonFile(data: Data, onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let dealersDataURL = documentsURL.appendingPathComponent(Constants.DEALER_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            try data.write(to: dealersDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: data, isSuccess: false))
            Logger.log("Failed to saveDealersDataToJson with error \(error)")
        }
    }
    
    func serializeDealersData(data: Data) -> DealerResponse {
        return DealerResponse(jsonMapOptional: JsonUtil.getJsonMap(rawData: data))
    }
    
    /*func getDealersFromServer(filePath: String, onResult: @escaping (DataResult<DealerResponse>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get dealers")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        Logger.log("fetching dealers from server using the remote path \(filePath)")
        
        let storage = Storage.storage()
        let storageReference = storage.reference()
        let dealerJsonReference = storageReference.child(filePath)
        
        dealerJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
            guard let jsonRawData = jsonRawDataOptional else {
                Logger.log("Error unwrapping raw json data. Nothing to do!")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
        
            let dealerResponse = DealerResponse(jsonMapOptional: JsonUtil.getJsonMap(rawData: jsonRawData))
            onResult(DataResult(data: dealerResponse, isSuccess: true))
        }
        
    }*/
    
    
    
}
