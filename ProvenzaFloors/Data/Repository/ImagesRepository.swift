//
//  ImagesRepository.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase
import Zip

class ImageRepository {
    
    func downloadAndSaveZippedImages(filePath: String, downloadImagesZipObserver: WorkObserver?, onResult: @escaping (DataResult<Void>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            Logger.log("Not logged in! Cannot get zipped images")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        let storage = StorageFactory.getFirebaseStorage()
        let storageReference = storage.reference()
        let imagesZipReference = storageReference.child(filePath)
        
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_IMAGES_FILE_NAME)
        
        let downloadZipTask = imagesZipReference.write(toFile: localURL) { (urlOptional, errorOptional) in
            if let error = errorOptional {
                Logger.log("Error occurred during getData with description \(error)")
                onResult(DataResult(data: nil, isSuccess: false))
            }
            
            if let error = errorOptional {
                Logger.log("Error downloadingAndSaving zipped images \(error)")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            Logger.log("Zipped images downloaded and saved successfully!")
            onResult(DataResult(data: nil, isSuccess: true))
        }
        
        downloadZipTask.observe(.progress) { (taskSnapshot) in
            guard let observer = downloadImagesZipObserver else {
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
    
    func processDownloadedImages(onResult: @escaping (DataResult<Void>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let destinationPath = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_IMAGES_FILE_NAME)
        
        Logger.log("Trying to process downloadedImages for local file path \(localURL)")
        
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
    
    
}
