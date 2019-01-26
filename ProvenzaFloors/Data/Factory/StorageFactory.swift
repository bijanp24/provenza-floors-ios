//
//  StorageFactory.swift
//  ProvenzaFloors
//
//  Created by Jordan Pourazari on 1/26/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import Firebase

class StorageFactory {
    
    static func getFirebaseStorage() -> Storage {
        let storage = Storage.storage()
        storage.maxDownloadRetryTime = 2
        return storage
    }
    
}
