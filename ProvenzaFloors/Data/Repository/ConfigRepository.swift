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
    
    func getConfigFromServer(onSuccess: @escaping (Config?) -> Void, onError: @escaping () -> Void, getConfigObserver: WorkObserver?) {
        Logger.log("Getting config!")
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let configsJsonReference = storageReference.child(Constants.CONFIG_REMOTE_PATH)
        
        let getConfigDownloadTask:StorageDownloadTask = configsJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
            if let error = fetchErrorOptional {
                Logger.log("Error occurred during getData with description \(error)")
                onError()
            }
            
            guard let jsonRawData = jsonRawDataOptional else {
                Logger.log("Error unwrapping raw json data. Nothing to do!")
                onError()
                return
            }
            
            do {
                let config = try JSONDecoder().decode(Config.self, from: jsonRawData)
                onSuccess(config)
            } catch {
                Logger.log("Failed to decode Config: \(error)")
                onError()
            }
        }
        
        guard let configObserver = getConfigObserver else {
            return
        }
        
        getConfigDownloadTask.observe(.failure) { (failureSnapshot) in
            Logger.log("Failure")
        }
        
        getConfigDownloadTask.observe(.progress) { downloadSnaphot in
            let percentComplete = 100.0 * Double(downloadSnaphot.progress!.completedUnitCount)
                / Double(downloadSnaphot.progress!.totalUnitCount)
            configObserver.onProgressUpdated(progress: percentComplete)
        }
        
    }
    
}
