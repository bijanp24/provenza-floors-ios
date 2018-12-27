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
    
    func saveDealersDataToFile(data: Data, onSuccess: @escaping () -> Void, onError: @escaping () -> Void) {
        
    }
    
    func serializeDealersData(data: Data, onSuccess: @escaping () -> Void, onError: @escaping () -> Void) {
        
    }
    
    func getDealersFromServer(filePath: String, onResult: @escaping (DataResult<DealerResponse>) -> Void) {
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
        
    }
    
    
    
}
