//
//  SliderHomePageCell.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import ImageSlideshow

class SliderHomePageCell : HomePageCell {
    
    var mImageSources: [ImageSource]?
    var mSlider: ImageSlideshow?
    var mSliderCollection: SliderCollection?
    var mSliderHeightConstraint = NSLayoutConstraint()
    var mCellBottomEdgeConstraint = NSLayoutConstraint()
    var mCellHeightConstraint = NSLayoutConstraint()
    var mSelfHeightConstraint = NSLayoutConstraint()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        initSlider()
        self.selectionStyle = .none
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func bindCellModel(cellModel: HomePageCellModel) {
        let sliderCollection = SliderCollection(data:cellModel.mCellData?["items"] as? [[String: Any]])
        mSliderCollection = sliderCollection
        Logger.log("Binding slider cell with collection of \(sliderCollection.getCount()) items")
        
        if let sliderItems = sliderCollection.mSliderItems {
            for sliderItem in sliderItems {
                Logger.log("Slider title \(sliderItem.mTitle) slider filename \(sliderItem.mFileName) slider action url \(sliderItem.mActionUrl)")
            }
            bindSliderItems(sliderItems: sliderItems)
        }
    }
    
    func updateSliderHeightConstraint() {
        let height = ImageViewUtil.getSliderHeight()
        mSliderHeightConstraint.constant = height
        //self.contentView.layoutIfNeeded()
        
        //mCellHeightConstraint.constant = height
        //mSelfHeightConstraint.constant = height

        //self.contentView.removeConstraint(mCellBottomEdgeConstraint)
        //mCellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mSlider!, attribute: .bottom, multiplier: 1, constant: 0)
        //self.contentView.addConstraint(mCellBottomEdgeConstraint)
    }
    
    func initSlider() {
        mSlider = ImageSlideshow()
        self.contentView.addSubview(mSlider!)
        mSlider?.slideshowInterval = 5
        mSlider?.translatesAutoresizingMaskIntoConstraints = false
        mSlider?.contentScaleMode = .scaleAspectFit
        
        let height = ImageViewUtil.getSliderHeight()
        
        let leadingEdgeConstraint = NSLayoutConstraint(item: mSlider!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 0)
        let trailingEdgeConstraint = NSLayoutConstraint(item: mSlider!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: 0)
        let topEdgeConstraint = NSLayoutConstraint(item: mSlider!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 0)
        let heightConstraint = NSLayoutConstraint(item: mSlider!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: height.rounded())
        let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mSlider!, attribute: .bottom, multiplier: 1, constant: 0)
        //let selfHeightConstraint = NSLayoutConstraint(item: self, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: height.rounded())
        //let cellHeightConstraint = NSLayoutConstraint(item: self.contentView, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: height.rounded())
        
        mSliderHeightConstraint = heightConstraint
        mCellBottomEdgeConstraint = cellBottomEdgeConstraint
        //mCellHeightConstraint = cellHeightConstraint
        
        //mSelfHeightConstraint = selfHeightConstraint
        
        self.contentView.addConstraints([leadingEdgeConstraint, trailingEdgeConstraint, topEdgeConstraint, mSliderHeightConstraint, mCellBottomEdgeConstraint])
        //self.addConstraint(mSelfHeightConstraint)
        
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(onSliderTapped))
        mSlider?.addGestureRecognizer(gestureRecognizer)
        
    }
    
    func bindSliderItems(sliderItems: [SliderItem]) {
        mImageSources = [ImageSource]()
        for item in sliderItems {
            guard let sliderItemFileName = item.mFileName else {
                continue
            }
            
            let sliderItemImageData = loadSliderItemData(fileName: sliderItemFileName)
            guard let imageFileData = sliderItemImageData else {
                continue
            }
            
            ImageCache.getInstance()?.cacheImageData(key: sliderItemFileName, data: imageFileData)
            
            let uiImageOptional = UIImage(data: imageFileData)
            guard let uiImage = uiImageOptional else {
                continue
            }
            
            let imageInputSource = ImageSource(image: uiImage)
            mImageSources?.append(imageInputSource)
        }
        
        if let sliderInputs = mImageSources {
            mSlider?.setImageInputs(sliderInputs)
            
        }
    }
    
    func loadSliderItemData(fileName: String) -> Data? {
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
    
    @objc func onSliderTapped(sender: UITapGestureRecognizer) {
    
        guard let page = mSlider?.currentPage else {
            return
        }
        
        guard let actionUrl = mSliderCollection?.mSliderItems?[page].mActionUrl else {
            return
        }
        
        handleImageClick(actionUrl: actionUrl)
    }
    
    func handleImageClick(actionUrl: String?)
    {
        NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
    }
    
}

class SliderCollection {
    var mSliderItems: [SliderItem]?
    
    init(data: [[String:Any]]?) {
        if let sliderData = data {
            mSliderItems = [SliderItem]()
            for slider in sliderData {
                mSliderItems?.append(SliderItem(data: slider))
            }
        }
    }
    
    func getCount() -> Int? {
        return mSliderItems?.count
    }
}

class SliderItem {
    var mFileName: String?
    var mTitle: String?
    var mActionUrl: String?
    
    init(data: [String: Any]) {
        mFileName = data["fileName"] as? String
        mTitle = data["title"] as? String
        mActionUrl = data["actionUrl"] as? String
    }
}
