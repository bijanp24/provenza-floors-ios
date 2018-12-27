//
//  ConfigManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase

class ConfigRepository {
    
    func getConfigFromServer(onSuccess: @escaping (Config?) -> Void, onError: @escaping () -> Void) {
        Logger.log("Getting config!")
        
        let storage = Storage.storage()
        let storageReference = storage.reference()
        let configsJsonReference = storageReference.child(Constants.CONFIG_REMOTE_PATH)
        
        configsJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
            guard let jsonRawData = jsonRawDataOptional else {
                Logger.log("Error unwrapping raw json data. Nothing to do!")
                onError()
                return
            }
            
            let config = Config(jsonMapOptional: JsonUtil.getJsonMap(rawData: jsonRawData))
            onSuccess(config)
        }
        
    }
    
}
