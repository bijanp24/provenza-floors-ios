//
//  HomepagePresenter.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import ImageSlideshow

class HomepagePresenter : HomepageActions {
    
    var mView: HomepageView?
    
    var mImageSources: [InputSource]?
    
    init(view: HomepageView) {
        mView = view
        mImageSources = [InputSource]()
    }
    /*
    func loadHomepage() {
        let homePageObject = HomepageManager.getInstance()?.mHomepage
        guard let homePageImages = homePageObject?.mImages else {
            Logger.log("Unable to load home page images!")
            return
        }
        
        loadAllHomepageImages(images: homePageImages)
    }
    
    func loadAllHomepageImages(images: [String]) {
        for imageFile in images {
            let imageFileDataOptional = loadImageFile(fileName: imageFile)
            
            guard let imageFileData = imageFileDataOptional else {
                continue
            }
            
            let uiImageOptional = UIImage(data: imageFileData)
            guard let uiImage = uiImageOptional else {
                continue
            }
            
            let imageInputSource = ImageSource(image: uiImage)
            mImageSources?.append(imageInputSource)
        }
        mView?.onSliderImagesLoaded(images: mImageSources)
    }
    
    func loadImageFile(fileName: String) -> Data? {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let documentsImageURL = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        let imageURL = documentsImageURL.appendingPathComponent(fileName)
        
        do {
            let data = try Data(contentsOf: imageURL)
            return data
        } catch {
            Logger.log("Exception occurred trying to load image \(error)")
            return nil
        }
    }*/
    
}
