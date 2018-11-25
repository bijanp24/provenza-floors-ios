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
    
    func downloadAndSaveZippedImages(filePath: String, onResult: @escaping (DataResult<Void>) -> Void) {
        guard let isLoggedIn = AuthManager.getInstance()?.isLoggedIn(), isLoggedIn == true else {
            print("Not logged in! Cannot get zipped images")
            onResult(DataResult(data: nil, isSuccess: false))
            return
        }
        
        let storage = Storage.storage()
        let storageReference = storage.reference()
        let imagesZipReference = storageReference.child(filePath)
        
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_IMAGES_FILE_NAME)
        
        let downloadZipTask = imagesZipReference.write(toFile: localURL) { (urlOptional, errorOptional) in
            if let error = errorOptional {
                print("Error downloadingAndSaving zipped images \(error)")
                onResult(DataResult(data: nil, isSuccess: false))
                return
            }
            
            print("Zipped images downloaded and saved successfully!")
            onResult(DataResult(data: nil, isSuccess: true))
        }
        
        downloadZipTask.observe(.progress) { (taskSnapshot) in
            if let downloadProgress = taskSnapshot.progress {
                let percentComplete = 100.0 * Double(downloadProgress.completedUnitCount) / Double(downloadProgress.totalUnitCount)
                print("Download percentComplete \(percentComplete)")
                print("Download has reached \(downloadProgress.fractionCompleted) progress!")
            }
        }
    }
    
    func processDownloadedImages(onResult: @escaping (DataResult<Void>) -> Void) {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let destinationPath = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        let localURL = documentsURL.appendingPathComponent(Constants.LOCAL_ZIP_IMAGES_FILE_NAME)
        
        print("Trying to process downloadedImages for local file path \(localURL)")
        
        DebugUtil.printDocumentsDirectory()
        
        do {
            try Zip.unzipFile(localURL, destination: destinationPath, overwrite: true, password: "", progress: { (progress) -> () in
                print("File unzipping progress \(progress)")
                if (progress == 1.0) {
                    //todo delete zipped file
                    do {
                        try FileManager.default.removeItem(at: localURL)
                        onResult(DataResult(data: nil, isSuccess: true))
                    } catch {
                        print("Exception trying to delete zipped file \(error)")
                        onResult(DataResult(data: nil, isSuccess: false))
                    }
                }
            }, fileOutputHandler: { (url) -> () in
                print("file unzipped and output at \(url)")
            })
        } catch {
            onResult(DataResult(data: nil, isSuccess: false))
            print("Exception occurred while trying to unzip files \(error)")
        }
    }
    
    
}
