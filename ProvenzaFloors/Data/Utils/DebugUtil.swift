//
//  DebugUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class DebugUtil {
    
    static func printDocumentsDirectory() {
        let fileManager = FileManager.default
        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        do {
            let fileURLs = try fileManager.contentsOfDirectory(at: documentsURL, includingPropertiesForKeys: nil)
            print("*** STARTING DOCUMENTS DIRECTORY DUMP ***")
            for fileUrl in fileURLs {
                print("File: \(fileUrl)")
            }
                print("*** ENDING DOCUMENTS DIRECTORY DUMP ***")
        } catch {
            print("Error while enumerating files \(documentsURL.path): \(error.localizedDescription)")
        }
    }
    
    static func printImagesDirectory() {
        let fileManager = FileManager.default
        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let imagesURL = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        do {
            let fileURLs = try fileManager.contentsOfDirectory(at: imagesURL, includingPropertiesForKeys: nil)
            print("*** STARTING IMAGES DIRECTORY DUMP ***")
            for fileUrl in fileURLs {
                print("File: \(fileUrl)")
            }
            print("*** ENDING IMAGES DIRECTORY DUMP ***")
        } catch {
            print("Error while enumerating files \(documentsURL.path): \(error.localizedDescription)")
        }
    }
    
}
