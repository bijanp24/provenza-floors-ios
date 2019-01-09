//
//  ProductViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class ProductViewController : BaseViewController  {
    
    
    @IBOutlet weak var mScrollView: UIScrollView!
    //var mScrollView : UIScrollView?
    //var mContentView : UIView?
    
    var mCollectionNameLabel : UILabel?
    var mImageView : UIImageView?
    var mColorNameTextView : UILabel?
    var mSKUTextView : UILabel?
    var mSpecsTextView : UITextView?
    
    //Testing
    var mTestImageView : UIImageView?
    var mTestImageView2 : UIImageView?
    
    var mSelectedProduct : Product?
    var mProducts : [Product]?
    
    var mScrollViewHeight: CGFloat = 0
    
    //test value
    //let testSKU = "PRO2300"
    
    override func viewDidLoad() {
        guard let extras = mLaunchExtras else {
            return
        }
        let sku = extras["sku"] as? String
        mSelectedProduct = ProductManager.getInstance()?.getProductBySKU(sku: sku)
        let collectionName = mSelectedProduct?.mCollection
        mProducts = ProductManager.getInstance()?.getProductsByCollectionName(collectionName: collectionName)
        initTitleTextFields()
        initImage()
        //initSpecs()
        mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
        //initImages
        //initScrollView()
        //initContentView()
        //initContentView()
        //initImageViews()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: false)
    }
    
    func initTitleTextFields() {
        mColorNameTextView = UILabel()
        mColorNameTextView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mColorNameTextView!)
        
       
        mColorNameTextView?.font = UIFont.boldSystemFont(ofSize: 16)
        //mColorNameTextView?.font = UIFont(name: font, size: 16)
        let colorNameFontSize = UIFont.boldSystemFont(ofSize: 16).lineHeight
            
        
        //let scale = UIScreen.main.scale
        let colorTopConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .top, relatedBy: .equal, toItem: mScrollView, attribute: .top, multiplier: 1, constant: 24)
        let colorHeightConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: colorNameFontSize)
        let colorWidthConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mScrollView.bounds.width)
        let colorCenterConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollView.addConstraints([colorTopConstraint, colorHeightConstraint, colorWidthConstraint, colorCenterConstraint])
        
        mColorNameTextView?.textAlignment = .center
        guard let colorName = mSelectedProduct?.mColorDisplayName else {
            return
        }
        mColorNameTextView?.text = colorName.uppercased()
        
        
        guard let colorNameTextHeight = mColorNameTextView?.frame.size.height else {
            return
        }
        mScrollViewHeight += colorNameTextHeight
        
        mSKUTextView = UILabel()
        mSKUTextView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mSKUTextView!)
        
        guard let skuFontName = mSKUTextView?.font?.fontName else {
            return
        }
        mSKUTextView?.font = UIFont(name: skuFontName, size: 12)
        guard let skuFontSize = UIFont(name: skuFontName, size: 12)?.lineHeight else {
            return
        }
        
        let skuTopConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .top, relatedBy: .equal, toItem: mColorNameTextView, attribute: .bottom, multiplier: 1, constant: 0)
        let skuHeightConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: skuFontSize)
        let skuWidthConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mScrollView.bounds.width)
        let skuCenterConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollView.addConstraints([skuTopConstraint, skuHeightConstraint, skuWidthConstraint, skuCenterConstraint])
        
        mSKUTextView?.textAlignment = .center
        guard let sku = mSelectedProduct?.mSKU else {
            return
        }
        mSKUTextView?.text = sku
        
        
        guard let skuTextHeight = mSKUTextView?.frame.size.height else {
            return
        }
        mScrollViewHeight += skuTextHeight
        
    }
    
    func initImage() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mImageView!)
        
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mSKUTextView, attribute: .bottom, multiplier: 1, constant: 0)
        let heightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let widthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let centerConstraint = NSLayoutConstraint(item: mImageView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollView.addConstraints([topConstraint, heightConstraint, widthConstraint, centerConstraint])
        
        mScrollViewHeight += 24 + 126 * scale
        
        guard let extras = mLaunchExtras else {
            return
        }
        let sku = extras["sku"] as? String
        
        guard let productFileName = ProductManager.getInstance()?.getProductBySKU(sku: sku)?.mFileName else {
            return
        }
        let productFileNameJPG = productFileName + ".jpg"
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: imageData)
        
    }
    
    func initSpecs() {
        mSpecsTextView = UITextView()
        mSpecsTextView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mSpecsTextView!)
        
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mSpecsTextView!, attribute: .top, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 24)
        let heightConstraint = NSLayoutConstraint(item: mSpecsTextView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 63 * scale)
        let widthConstraint = NSLayoutConstraint(item: mSpecsTextView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let centerConstraint = NSLayoutConstraint(item: mSpecsTextView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollViewHeight += 24 + 63 * scale
        
        mScrollView.addConstraints([topConstraint, heightConstraint, widthConstraint, centerConstraint])
        
        guard let product = mSelectedProduct, let colorName = product.mColorName, let sku = product.mSKU, let specie = product.mSpecie, let collectionName = product.mCollection else {
            return
        }
        let colorNameText = "Color Name: " + colorName
        let collectionNameText = "Collection: " + collectionName
        let skuText = "SKU: " + sku
        let specieText = "Specie: " + specie
        
        mSpecsTextView?.text = colorNameText + "\n" + collectionNameText + "\n" + skuText + "\n" + specieText
        
    }
    
    
    
    //Test method for testing scrollview functionality
    /*
    func initImages() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mImageView!)
        
        mTestImageView = UIImageView()
        mTestImageView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mTestImageView!)
        
        mTestImageView2 = UIImageView()
        mTestImageView2?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView.addSubview(mTestImageView2!)
        
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mScrollView, attribute: .top, multiplier: 1, constant: 24)
        let heightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let widthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let centerConstraint = NSLayoutConstraint(item: mImageView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollViewHeight += 24 + 126 * scale
        
        let testTopConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 24)
        let testHeightConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let testWidthConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let testCenterConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollViewHeight += 24 + 126 * scale
        
        let test2TopConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .top, relatedBy: .equal, toItem: mTestImageView, attribute: .bottom, multiplier: 1, constant: 24)
        let test2HeightConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let test2WidthConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let test2CenterConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .centerX, relatedBy: .equal, toItem: mScrollView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mScrollViewHeight += 24 + 126 * scale
        
        mScrollView.addConstraints([topConstraint, heightConstraint, widthConstraint, centerConstraint])
        mScrollView.addConstraints([testTopConstraint, testHeightConstraint, testWidthConstraint, testCenterConstraint])
        mScrollView.addConstraints([test2TopConstraint, test2HeightConstraint, test2WidthConstraint, test2CenterConstraint])
        
        guard let productFileName = ProductManager.getInstance()?.getProductBySKU(sku: self.testSKU)?.mFileName else {
            return
        }
        let productFileNameJPG = productFileName + ".jpg"
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: imageData)
        mTestImageView?.image = UIImage(data: imageData)
        mTestImageView2?.image = UIImage(data: imageData)
        
    }
    */
    /*
    func initScrollView() {
        mScrollView = UIScrollView()
        mScrollView?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mScrollView!)
        
        let scrollViewTopConstraint = NSLayoutConstraint(item: mScrollView!, attribute: .top, relatedBy: .equal, toItem: self.view, attribute: .top, multiplier: 1, constant: 0)
        let scrollViewBottomConstraint = NSLayoutConstraint(item: mScrollView!, attribute: .bottom, relatedBy: .equal, toItem: self.view, attribute: .bottom, multiplier: 1, constant: 0)
        let scrollViewLeadingConstraint = NSLayoutConstraint(item: mScrollView!, attribute: .leading, relatedBy: .equal, toItem: self.view, attribute: .leading, multiplier: 1, constant: 0)
        let scrollViewTrailingConstraint = NSLayoutConstraint(item: mScrollView!, attribute: .trailing, relatedBy: .equal, toItem: self.view, attribute: .trailing, multiplier: 1, constant: 0)
        
      
        self.view.addConstraints([scrollViewTopConstraint, scrollViewBottomConstraint, scrollViewLeadingConstraint, scrollViewTrailingConstraint])
        
    }
    */
    /*
    func initContentView() {
        mContentView = UIView()
        mContentView?.translatesAutoresizingMaskIntoConstraints = false
        mScrollView?.addSubview(mContentView!)
        
        let contentViewTopConstraint = NSLayoutConstraint(item: mContentView!, attribute: .top, relatedBy: .equal, toItem: mScrollView!, attribute: .top, multiplier: 1, constant: 0)
        let contentViewLeadingConstraint = NSLayoutConstraint(item: mContentView!, attribute: .leading, relatedBy: .equal, toItem: mScrollView!, attribute: .leading, multiplier: 1, constant: 0)
        let contentViewTrailingConstraint = NSLayoutConstraint(item: mContentView!, attribute: .trailing, relatedBy: .equal, toItem: mScrollView!, attribute: .trailing, multiplier: 1, constant: 0)
        let contentViewBottomConstraint = NSLayoutConstraint(item: mContentView!, attribute: .bottom, relatedBy: .equal, toItem: mScrollView!, attribute: .bottom, multiplier: 1, constant: 0)
        
        mScrollView?.addConstraints([contentViewTopConstraint, contentViewLeadingConstraint, contentViewTrailingConstraint, contentViewBottomConstraint])
    }
    */
    
    /*
    func initContentView() {
        mContentView = UIView()
        mContentView?.translatesAutoresizingMaskIntoConstraints = false
        
        mScrollView?.addSubview(mContentView!)
        
        //let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mScrollView!, attribute: .bottom, multiplier: 1, constant: 48)
        
        let contentViewTopConstraint = NSLayoutConstraint(item: mContentView!, attribute: .top, relatedBy: .equal, toItem: mScrollView!, attribute: .top, multiplier: 1, constant: 0)
        let contentViewBottomConstraint = NSLayoutConstraint(item: mContentView!, attribute: .bottom, relatedBy: .equal, toItem: mScrollView!, attribute: .bottom, multiplier: 1, constant: 0)
        let contentViewLeadingConstraint = NSLayoutConstraint(item: mContentView!, attribute: .leading, relatedBy: .equal, toItem: mScrollView!, attribute: .leading, multiplier: 1, constant: 0)
        let contentViewTrailingConstraint = NSLayoutConstraint(item: mContentView!, attribute: .trailing, relatedBy: .equal, toItem: mScrollView!, attribute: .trailing, multiplier: 1, constant: 0)
        
        mScrollView?.addConstraints([contentViewTopConstraint, contentViewBottomConstraint, contentViewLeadingConstraint, contentViewTrailingConstraint])
    
    }
    */
    /*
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
    */
    
    /*
    func initImageViews() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView!.addSubview(mImageView!)
        
        mTestImageView = UIImageView()
        mTestImageView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView!.addSubview(mTestImageView!)
        
        mTestImageView2 = UIImageView()
        mTestImageView2?.translatesAutoresizingMaskIntoConstraints = false
        mContentView!.addSubview(mTestImageView2!)
        
        let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mContentView!, attribute: .bottom, multiplier: 1, constant: 48)
        let imageTestImageViewTopConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .top, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 48)
        let imageTestImageView2TopConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .top, relatedBy: .equal, toItem: mTestImageView!, attribute: .bottom, multiplier: 1, constant: 48)
        
        let scale = UIScreen.main.scale
        
        let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let imageViewWidthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let imageTestViewHeightConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let imageTestViewWidthConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let imageTestView2HeightConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let imageTestView2WidthConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        
        
        let imageViewCenterConstraint = NSLayoutConstraint(item: mImageView!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        let imageTestViewCenterConstraint = NSLayoutConstraint(item: mTestImageView!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        let imageTestView2CenterConstraint = NSLayoutConstraint(item: mTestImageView2!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)

        mImageView?.centerXAnchor.constraint(equalTo: mContentView!.centerXAnchor).isActive = true
        mTestImageView?.centerXAnchor.constraint(equalTo: mContentView!.centerXAnchor).isActive = true
        mTestImageView2?.centerXAnchor.constraint(equalTo: mContentView!.centerXAnchor).isActive = true
        
        mContentView!.addConstraints([imageViewTopConstraint, imageViewHeightConstraint, imageViewWidthConstraint, imageViewCenterConstraint])
        mContentView!.addConstraints([imageTestImageViewTopConstraint, imageTestViewHeightConstraint, imageTestViewWidthConstraint, imageTestViewCenterConstraint ])
        mContentView!.addConstraints([imageTestImageView2TopConstraint, imageTestView2HeightConstraint, imageTestView2WidthConstraint, imageTestView2CenterConstraint ])
 
        guard let productFileName = ProductManager.getInstance()?.getProductBySKU(sku: self.testSKU)?.mFileName else {
            return
        }
        let productFileNameJPG = productFileName + ".jpg"
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: imageData)
        mTestImageView?.image = UIImage(data: imageData)
        mTestImageView2?.image = UIImage(data: imageData)
        
    }
     */
    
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

class Specifications {
    
}
