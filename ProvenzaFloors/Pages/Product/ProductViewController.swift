//
//  ProductViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class ProductViewController : BaseViewController {
    
    var mCollectionNameLabel : UILabel?
    var mImageView : UIImageView?
    
    let testSKU = "PRO2300"
    
    override func viewDidLoad() {
        initLabel()
        initImageView()
    }
    
    func initLabel() {
        mCollectionNameLabel = UILabel()
        mCollectionNameLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.view.addSubview(mCollectionNameLabel!)
        
        let collectionNameLabelTopConstraint = NSLayoutConstraint(item: mCollectionNameLabel!, attribute: .top, relatedBy: .equal, toItem: self.view, attribute: .top, multiplier: 1, constant: 24)
        let collectionNameLeadingConstraint = NSLayoutConstraint(item: mCollectionNameLabel!, attribute: .leading, relatedBy: .equal, toItem: self.view, attribute: .leading, multiplier: 1, constant: 24)
        //let collectionNameTrailingConstraint = NSLayoutConstraint(item: mCollectionNameLabel!, attribute: .trailing, relatedBy: .equal, toItem: self.view, attribute: .trailing, multiplier: 1, constant: 8)
        //let collectionNameBottomConstraint = NSLayoutConstraint(item: mCollectionNameLabel!, attribute: .bottom, relatedBy: .equal, toItem: self.view, attribute: .bottom, multiplier: 1, constant: 8)
        
        self.view.addConstraints([collectionNameLabelTopConstraint, collectionNameLeadingConstraint])
        
        guard let extras = mLaunchExtras else {
            return
        }
        let name = extras["name"] as? String
        mCollectionNameLabel?.text = name
    }
    
    func initImageView() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mImageView!)
        
        let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mCollectionNameLabel!, attribute: .bottom, multiplier: 1, constant: 48)
        let imageViewLeadingConstraint = NSLayoutConstraint(item: mImageView!, attribute: .leading, relatedBy: .equal, toItem: mCollectionNameLabel!, attribute: .leading, multiplier: 1, constant: 0)
        
        self.view.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint])
        
        guard let productFileName = ProductManager.getInstance()?.getProductBySKU(sku: self.testSKU)?.mFileName else {
            return
        }
        
        let productFileNameJPG = productFileName + ".jpg"
        
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: imageData)
    }
    
    func loadItemData(fileName: String) -> Data? {
        if let cachedData = ImageCache.getInstance()?.getCachedImage(key: fileName) {
            Logger.log("Already have cached image data, returning from cache and not file i/o")
            return cachedData
        }
        
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let documentsImageURL = documentsURL.appendingPathComponent(Constants.LOCAL_DOCUMENTS_IMAGES_FOLDER)
        let imageURL = documentsImageURL.appendingPathComponent(fileName)
        
        Logger.log("Doing file i/o to get image data")
        
        do {
            let data = try Data(contentsOf: imageURL)
            return data
        } catch {
            Logger.log("Exception occurred trying to load image \(error)")
            return nil
        }
    }
    
    
}
