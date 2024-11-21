//
//  HomepageRepository.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase
import Zip

class HomepageRepository {
    
    func getHomepageFromServer(filePath: String, onResult: @escaping (DataResult<Data>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get homepage")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        Logger.log("fetching homepage from server using the remote path \(filePath)")
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let homePageJsonReference = storageReference.child(filePath)
        
        homePageJsonReference.getData(maxSize: Constants.MAX_JSON_DATA_SIZE) { (jsonRawDataOptional, fetchErrorOptional) in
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
    
    func downloadAndSaveZippedHomepageImages(filePath: String, downloadHomepageZipObserver: WorkObserver?, onResult: @escaping (DataResult<Void>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get zipped homepage images")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let homePageImagesZipReference = storageReference.child(filePath)
        
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_HOMEPAGE_IMAGES_FILE_NAME)
        
        let downloadZipTask = homePageImagesZipReference.write(toFile: localURL) { (urlOptional, errorOptional) in
            if let error = errorOptional {
                Logger.log("Error downloadingAndSaving zipped homepage images \(error)")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            Logger.log("Zipped homepage images downloaded and saved successfully!")
            onResult(DataResult(data: nil, isSuccess: true))
        }
        
        downloadZipTask.observe(.progress) { (taskSnapshot) in
            guard let observer = downloadHomepageZipObserver else {
                return
            }
            
            if let downloadProgress = taskSnapshot.progress {
                let percentComplete = 100.0 * Double(downloadProgress.completedUnitCount) / Double(downloadProgress.totalUnitCount)
                Logger.log("Download percentComplete \(percentComplete)")
                Logger.log("Download has reached \(downloadProgress.fractionCompleted) progress!")
                observer.onProgressUpdated(progress: percentComplete)
            }
        }
    }
    
    func saveHomepageDataToJsonFile(data: Data, onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let homepageDataURL = documentsURL.appendingPathComponent(Constants.HOMEPAGE_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            try data.write(to: homepageDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: data, isSuccess: false))
            Logger.log("Failed to saveHomepageDataToJsonFile with error \(error)")
        }
    }
    
    func getHomepageDataFromLocalData(onResult: @escaping (DataResult<Data>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let homepageDataURL = documentsURL.appendingPathComponent(Constants.HOMEPAGE_LOCAL_DATA_NAME + Constants.JSON_POSTFIX)
        
        do {
            let data = try Data(contentsOf: homepageDataURL)
            onResult(DataResult(data: data, isSuccess: true))
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            Logger.log("Failed to getHomepageDataFromLocalData with error \(error)")
        }
    }
    
    func processDownloadedHomepageImages(onResult: @escaping (DataResult<Void>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let destinationPath = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_HOMEPAGE_IMAGES_FILE_NAME)
        
        Logger.log("Trying to process downloadedHomePageImages for local file path \(localURL)")
        
        DebugUtil.printDocumentsDirectory()
        
        do {
            try Zip.unzipFile(localURL, destination: destinationPath, overwrite: true, password: "", progress: { (progress) -> () in
                Logger.log("File unzipping progress \(progress)")
                if (progress == 1.0) {
                    //todo delete zipped file
                    do {
                        try FileManager.default.removeItem(at: localURL)
                        onResult(DataResult(data: nil, isSuccess: true))
                    } catch {
                        Logger.log("Exception trying to delete zipped file \(error)")
                        onResult(DataResult(data: nil, isSuccess: false))
                    }
                }
            }, fileOutputHandler: { (url) -> () in
                Logger.log("file unzipped and output at \(url)")
            })
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            Logger.log("Exception occurred while trying to unzip files \(error)")
        }
    }
    
    func serializeHomepageToMemory(data: Data) -> Homepage {
        return Homepage(jsonMapOptional: JsonUtil.getJsonArrayMap(rawData: data))
    }
    
}
