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
    
    @IBOutlet weak var mContentView: UIView!
    //var mScrollView : UIScrollView?
    //var mContentView : UIView?
    
    var mSpecsView : Specifications?
    var mProductCarouselView : ProductCarouselView?
    var mCollectionNameLabel : UILabel?
    var mImageView : UIImageView?
    var mColorNameTextView : UILabel?
    var mSKUTextView : UILabel?
    var mExpandLabel : UILabel?
    //var mSpecsTextView : UITextView?
    
    //Testing
    var mTestImageView : UIImageView?
    var mTestImageView2 : UIImageView?
    
    var mSelectedProduct : Product?
    var mProducts : [Product]?
    
    var mScrollViewHeight: CGFloat = 0
    var mSpecsViewExpandedHeight: CGFloat = 0

    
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
        initSpecifications()
        initExpandLabel()
        initProductCarousel()
        initContentViewHeight()
        //initSpecs()
        //let scrollHeight = mScrollViewHeight
        //mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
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
        mContentView.addSubview(mColorNameTextView!)
        
       
        mColorNameTextView?.font = UIFont.boldSystemFont(ofSize: 16)
        //mColorNameTextView?.font = UIFont(name: font, size: 16)
        let colorNameFontSize = UIFont.boldSystemFont(ofSize: 16).lineHeight
            
        
        //let scale = UIScreen.main.scale
        let colorTopConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .top, relatedBy: .equal, toItem: mContentView, attribute: .top, multiplier: 1, constant: 24)
        let colorHeightConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: colorNameFontSize)
        let colorWidthConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mContentView.bounds.width)
        let colorCenterConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([colorTopConstraint, colorHeightConstraint, colorWidthConstraint, colorCenterConstraint])
        
        mColorNameTextView?.textAlignment = .center
        guard let colorName = mSelectedProduct?.mColorDisplayName else {
            return
        }
        mColorNameTextView?.text = colorName.uppercased()
        
        mScrollViewHeight += colorNameFontSize + 24
        
        mSKUTextView = UILabel()
        mSKUTextView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mSKUTextView!)
        
        guard let skuFontName = mSKUTextView?.font?.fontName else {
            return
        }
        mSKUTextView?.font = UIFont(name: skuFontName, size: 12)
        guard let skuFontSize = UIFont(name: skuFontName, size: 12)?.lineHeight else {
            return
        }
        
        let skuTopConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .top, relatedBy: .equal, toItem: mColorNameTextView, attribute: .bottom, multiplier: 1, constant: 0)
        let skuHeightConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: skuFontSize)
        let skuWidthConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mContentView.bounds.width)
        let skuCenterConstraint = NSLayoutConstraint(item: mSKUTextView!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([skuTopConstraint, skuHeightConstraint, skuWidthConstraint, skuCenterConstraint])
        
        mSKUTextView?.textAlignment = .center
        guard let sku = mSelectedProduct?.mSKU else {
            return
        }
        mSKUTextView?.text = sku
        
        mScrollViewHeight += skuFontSize
        
    }
    
    func initImage() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mImageView!)
        
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mSKUTextView, attribute: .bottom, multiplier: 1, constant: 0)
        let heightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126 * scale)
        let widthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101 * scale)
        let centerConstraint = NSLayoutConstraint(item: mImageView!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([topConstraint, heightConstraint, widthConstraint, centerConstraint])
        
        mScrollViewHeight += 126 * scale
        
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
    
    func initSpecifications() {
        let width = mContentView.bounds.width
        mSpecsView = Specifications(frame: CGRect(x: 0, y: 0, width: width, height: 0))
        
        
        mContentView.addSubview(mSpecsView!)
        mSpecsView?.translatesAutoresizingMaskIntoConstraints = false
        
        let topSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 8)
        let widthSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .width, relatedBy: .equal, toItem: mContentView, attribute: .width, multiplier: 1, constant: 0)
        //let bottomSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .bottom, relatedBy: .equal, toItem: mScrollView, attribute: .bottom, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([topSpecsConstraint, widthSpecsConstraint])
        mSpecsView?.bindProduct(product: mSelectedProduct)
        guard let specsHeight = mSpecsView?.mHeight, let heightToExpand = mSpecsView?.mHeightToExpand else {
            return
        }
        mScrollViewHeight += specsHeight + 8 - heightToExpand
        
    }
    
    func initExpandLabel () {
        mExpandLabel = UILabel()
        mExpandLabel?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mExpandLabel!)
        
        guard let expandFontName = mExpandLabel?.font?.fontName else {
            return
        }
        mExpandLabel?.font = UIFont(name: expandFontName, size: 12)
        guard let expandFontSize = UIFont(name: expandFontName, size: 12)?.lineHeight else {
            return
        }
        
        let topConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .top, relatedBy: .equal, toItem: mSpecsView!, attribute: .bottom, multiplier: 1, constant: 8)
        let heightConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: expandFontSize)
        let centerConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([topConstraint, heightConstraint, centerConstraint])
        
        mExpandLabel?.text = "Show More"
        mScrollViewHeight += expandFontSize + 8
        
        mExpandLabel?.isUserInteractionEnabled = true
        
        let expandLabelGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onExpandLabelClicked))
        mExpandLabel?.addGestureRecognizer(expandLabelGestureRecognizer)
        /*
        guard let height = mSpecsView?.frame.size.height else {
            return
        }
        mSpecsViewExpandedHeight = height
        
        var newFrame = mSpecsView?.frame;
        
        newFrame?.size.height = 100
        guard let frame = newFrame else {
            return
        }
        mSpecsView?.frame = frame
        */
        
        
        
    }
    
    @objc func onExpandLabelClicked(sender: UITapGestureRecognizer) {
        guard let height = mSpecsView?.mHeightToExpand else {
            return
        }
        if let isExpanded = mSpecsView?.mIsExpanded, isExpanded == true {
            mSpecsView?.contractView()
            mScrollViewHeight -= height
            //mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
            //let bottomOffset = CGPoint(x: 0, y: mScrollView.contentSize.height - mScrollView.bounds.size.height)
            //mScrollView.setContentOffset(bottomOffset, animated: true)
        } else {
            mSpecsView?.expandView()
            mScrollViewHeight += height
            //mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
            //let bottomOffset = CGPoint(x: 0, y: mScrollView.contentSize.height - mScrollView.bounds.size.height)
            //mScrollView.setContentOffset(bottomOffset, animated: true)
            //mScrollView.setContentOffset(CGPoint(x: 0, y: mScrollView.contentSize.height ), animated: true)
        }
    }
    
    func initProductCarousel() {
        mProductCarouselView = ProductCarouselView()
        mProductCarouselView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mProductCarouselView!)
        
        let topConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .top, relatedBy: .equal, toItem: mExpandLabel, attribute: .bottom, multiplier: 1, constant: 8)
        //let heightConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: height)
        let leadingConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 0)
        let trailingConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: 0)
        //let widthConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: width)
        
        mContentView.addConstraints([topConstraint, leadingConstraint, trailingConstraint])
        mScrollViewHeight += 150
        
        mProductCarouselView?.bindCellModel(products: mProducts)
    }
    
    func initContentViewHeight() {
        let contentViewBottomConstraint = NSLayoutConstraint(item: mContentView, attribute: .bottom, relatedBy: .equal, toItem: self.mProductCarouselView, attribute: .bottom, multiplier: 1, constant: 24)
        mScrollView.addConstraint(contentViewBottomConstraint)
    }
    
    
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
        //let colorNameText = "Color Name: " + colorName
        //let collectionNameText = "Collection: " + collectionName
        //let skuText = "SKU: " + sku
        //let specieText = "Specie: " + specie
        
        //mSpecsTextView?.text = colorNameText + "\n" + collectionNameText + "\n" + skuText + "\n" + specieText
        
    }
    */
    
    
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

class Specifications : UIView {
    
    var mProduct : Product?
    var mLabels : [UILabel]?
    //var mTitles : [String]?
    //var mData : [String]?
    var mSpecs :  [(title: String?, line1: String?, line2: String?)]?
    var mLabelHeights : [CGFloat]?
    var mHeightToExpand : CGFloat = 0
    var mHeight : CGFloat = 0
    var mIsExpanded : Bool?
    var mBottomConstraint : NSLayoutConstraint?
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func bindProduct (product : Product?) {
        mProduct = product
        mIsExpanded = false
        initSpecs()
        initView()
    }
    
    func initSpecs() {
        mSpecs = [(title: String?, line1: String?, line2: String?)]()
        guard let product = mProduct else {
            return
        }
        if let species = product.mSpecie, !species.isEmpty {
            mSpecs?.append((title: "SPECIES", line1: species.uppercased(), line2: nil))
        }
        if let style = product.mDescription, !style.isEmpty {
            mSpecs?.append((title: "STYLE", line1: style.uppercased(), line2: nil))
        }
        if let width = product.mDisplayWidth, let length = product.mDisplayLength, let thickness = product.mThickness, !width.isEmpty, !length.isEmpty, !thickness.isEmpty {
            let dimensions = width + " * " + length + " * " + thickness
            mSpecs?.append((title: "DIMENSIONS", line1: dimensions.uppercased(), line2: nil))
        }
        if let finish = product.mFinishType, !finish.isEmpty {
            mSpecs?.append((title: "FINISH", line1: finish.uppercased(), line2: nil))
        }
        if let grade = product.mGrade, !grade.isEmpty {
            mSpecs?.append((title: "GRADE", line1: grade.uppercased(), line2: nil))
        }
        if let construction = product.mConstructionType, !construction.isEmpty {
            mSpecs?.append((title: "CONSTRUCTION", line1: construction.uppercased(), line2: nil))
        }
        if let installation = product.mInstallType, !installation.isEmpty {
            mSpecs?.append((title: "INSTALLATION", line1: installation.uppercased(), line2: nil))
        }
        if let residentialWarranty = product.mResidentialWarranty, !residentialWarranty.isEmpty {
            if let commercialWarranty = product.mCommercialWarranty, !commercialWarranty.isEmpty {
                    mSpecs?.append((title: "WARRANTY", line1: residentialWarranty.uppercased(), line2: commercialWarranty.uppercased()))
            } else {
                mSpecs?.append((title: "WARRANTY", line1: residentialWarranty.uppercased(), line2: nil))
            }
        }
        if let coverage = product.mCoverage, !coverage.isEmpty {
            mSpecs?.append((title: "COVERAGE", line1: coverage.uppercased(), line2: nil))
        }
        
    }
    
    func initView() {

        initLabels()
        guard let dimensionLabel = mLabels?[5] else {
            return
        }
        let selfBottomConstraint = NSLayoutConstraint(item: self, attribute: .bottom, relatedBy: .equal, toItem: dimensionLabel, attribute: .bottom, multiplier: 1, constant: 0)
        mBottomConstraint = selfBottomConstraint
        addConstraint(selfBottomConstraint)
        
        guard let size = mLabels?.count else {
            return
        }
        
        let lastIndex = size - 1
        for n in 6...lastIndex {
            mLabels?[n].isHidden = true
            guard let height = mLabelHeights?[n] else {
                return
            }
            mHeightToExpand += height
        }
        
    }
    
    func expandView() {
        guard let lastLabel = mLabels?.last else {
            return
        }
        guard let oldBottomConstraint = mBottomConstraint else {
            return
        }
        let selfBottomConstraint = NSLayoutConstraint(item: self, attribute: .bottom, relatedBy: .equal, toItem: lastLabel, attribute: .bottom, multiplier: 1, constant: 0)
        removeConstraint(oldBottomConstraint)
        addConstraint(selfBottomConstraint)
        mBottomConstraint = selfBottomConstraint
        guard let size = mLabels?.count else {
            return
        }
        let lastIndex = size - 1
        for n in 6...lastIndex {
            mLabels?[n].isHidden = false
        }
        mIsExpanded = true
    }
    
    func contractView() {
        guard let oldBottomConstraint = mBottomConstraint else {
            return
        }
        guard let dimensionLabel = mLabels?[5] else {
            return
        }
        let selfBottomConstraint = NSLayoutConstraint(item: self, attribute: .bottom, relatedBy: .equal, toItem: dimensionLabel, attribute: .bottom, multiplier: 1, constant: 0)
        removeConstraint(oldBottomConstraint)
        addConstraint(selfBottomConstraint)
        mBottomConstraint = selfBottomConstraint
        guard let size = mLabels?.count else {
            return
        }
        let lastIndex = size - 1
        for n in 6...lastIndex {
            mLabels?[n].isHidden = true
        }
        mIsExpanded = false
    }
    
    func initLabels() {
        mLabels = [UILabel]()
        mLabelHeights = [CGFloat]()
        guard let specs = mSpecs else {
            return
        }
        var currentIndex = 0
        for spec in specs {
            //let title = spec.title
            //let line1 = spec.line1
            //let line2 = spec.line2
            
            if let title = spec.title, let line1 = spec.line1 {
                
                let titleLabel = UILabel()
                titleLabel.translatesAutoresizingMaskIntoConstraints = false
                self.addSubview(titleLabel)
                
                titleLabel.font = UIFont.boldSystemFont(ofSize: 13)
                let titleLabelFontSize = UIFont.boldSystemFont(ofSize: 13).lineHeight
                titleLabel.textAlignment = .center
                
                var titleTopConstraint : NSLayoutConstraint
                
                if (currentIndex > 0) {
                    guard let previousLabel = mLabels?[currentIndex - 1] else {
                        return
                    }
                    titleTopConstraint = NSLayoutConstraint(item: titleLabel, attribute: .top, relatedBy: .equal, toItem: previousLabel, attribute: .bottom, multiplier: 1, constant: 8)
                } else {
                    titleTopConstraint = NSLayoutConstraint(item: titleLabel, attribute: .top, relatedBy: .equal, toItem: self, attribute: .top, multiplier: 1, constant: 8)
                }
                
                //let width = self.bounds.width
                let width = self.frame.width
                
                let titleHeightConstraint = NSLayoutConstraint(item: titleLabel, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: titleLabelFontSize)
                let titleWidthConstraint = NSLayoutConstraint(item: titleLabel, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: width)
                let titleCenterConstraint = NSLayoutConstraint(item: titleLabel, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0)
                
                
                self.addConstraints([titleTopConstraint, titleHeightConstraint, titleWidthConstraint, titleCenterConstraint])
                
                titleLabel.text = title
                mHeight += titleLabelFontSize + 8
                mLabelHeights?.append(titleLabelFontSize + 8)
                
                //do work
                mLabels?.append(titleLabel)
                currentIndex += 1
                
                //DataLine1Label
                
                let dataLine1Label = UILabel()
                dataLine1Label.translatesAutoresizingMaskIntoConstraints = false
                self.addSubview(dataLine1Label)
                
                dataLine1Label.textAlignment = .center
                
                guard let dataLine1FontName = dataLine1Label.font?.fontName else {
                    return
                }
                dataLine1Label.font = UIFont(name: dataLine1FontName, size: 12)
                guard let dataLine1LabelFontSize = UIFont(name: dataLine1FontName, size: 12)?.lineHeight else {
                    return
                }
                
                let dataLine1TopConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .top, relatedBy: .equal, toItem: titleLabel, attribute: .bottom, multiplier: 1, constant: 8)
                let dataLine1HeightConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: dataLine1LabelFontSize)
                let dataLine1WidthConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: width)
                let dataLine1CenterConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0)
                
                
                self.addConstraints([dataLine1TopConstraint, dataLine1HeightConstraint, dataLine1WidthConstraint, dataLine1CenterConstraint])
                
                dataLine1Label.text = line1
                mLabels?.append(dataLine1Label)
                mHeight += dataLine1LabelFontSize + 8
                mLabelHeights?.append(dataLine1LabelFontSize + 8)
                
                //mLabels?[currentIndex] = UILabel()
                //do work
                currentIndex += 1
                
                if let line2 = spec.line2 {
                    
                    let dataLine2Label = UILabel()
                    dataLine2Label.translatesAutoresizingMaskIntoConstraints = false
                    
                    dataLine2Label.textAlignment = .center
                    
                    guard let dataLine2FontName = dataLine2Label.font?.fontName else {
                        return
                    }
                    dataLine2Label.font = UIFont(name: dataLine2FontName, size: 12)
                    guard let dataLine2LabelFontSize = UIFont(name: dataLine1FontName, size: 12)?.lineHeight else {
                        return
                    }
                    
                    let dataLine2TopConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .top, relatedBy: .equal, toItem: dataLine1Label, attribute: .bottom, multiplier: 1, constant: 8)
                    let dataLine2HeightConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: dataLine2LabelFontSize)
                    let dataLine2WidthConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: width)
                    let dataLine2CenterConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0)
                    
                    self.addSubview(dataLine2Label)
                    self.addConstraints([dataLine2TopConstraint, dataLine2HeightConstraint, dataLine2WidthConstraint, dataLine2CenterConstraint])
                    
                    dataLine2Label.text = line2
                    mHeight += dataLine2LabelFontSize + 8
                    mLabelHeights?.append(dataLine2LabelFontSize + 8)
                    mLabels?.append(dataLine2Label)
                    
                    //do work
                    currentIndex+=1
                }
            }
        }
    }
}

class ProductCarouselView : UIView, UICollectionViewDelegate, UICollectionViewDataSource {
    
    var mTitleLabel: UILabel?
    //var mSelectAllLabel: UILabel?
    var mCollectionView: UICollectionView?
    var mCarousel: ProductCarousel?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initCarousel()
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let itemCount = mCarousel?.mItems?.count else {
            return 0
        }
        return itemCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductCarouselCell", for: indexPath) as? ProductCarouselCollectionCell else{
            return UICollectionViewCell()
        }
        
        if let carouselItems = mCarousel?.mItems{
            cell.bindCarouselItem(item: carouselItems[indexPath.row])
        }
        
        return cell
    }
    
    func initCarousel(){
        initCarouselTitle()
        initCollectionView()
        initCarouselHeight()
        
    }
    
    func bindCellModel(products: [Product]?) {
        var carousel = ProductCarousel(products: products)
        mCarousel = carousel
        mTitleLabel?.text = carousel.mTitle
    }
    
    func initCollectionView() {
        let collectionViewFlowLayout = UICollectionViewFlowLayout()
        collectionViewFlowLayout.scrollDirection = .horizontal
        collectionViewFlowLayout.itemSize = CGSize(width: 96, height: 128)
        collectionViewFlowLayout.minimumInteritemSpacing = 9
        collectionViewFlowLayout.minimumLineSpacing = 9
        let frame = CGRect(x: 0, y: 0, width: 320, height: 320)
        mCollectionView = UICollectionView(frame: frame, collectionViewLayout: collectionViewFlowLayout)
        mCollectionView?.translatesAutoresizingMaskIntoConstraints = false
        
        mCollectionView?.delegate = self
        mCollectionView?.dataSource = self
        
        self.addSubview(mCollectionView!)
        
        let collectionViewLeadingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .leading, relatedBy: .equal, toItem: self, attribute: .leading, multiplier: 1, constant: 14)
        let collectionViewTrailingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .trailing, relatedBy: .equal, toItem: self, attribute: .trailing, multiplier: 1, constant: -14)
        let collectionViewTopConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .top, relatedBy: .equal, toItem: mTitleLabel!, attribute: .bottom, multiplier: 1, constant: 8)
        let collectionViewHeightConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 128)
        
        self.addConstraints([collectionViewLeadingConstraint, collectionViewTrailingConstraint, collectionViewTopConstraint, collectionViewHeightConstraint])
        
        mCollectionView?.register(ProductCarouselCollectionCell.self, forCellWithReuseIdentifier: "ProductCarouselCell")
        
        mCollectionView?.backgroundColor = UIColor.white
        mCollectionView?.showsHorizontalScrollIndicator = false
    }
    
    func initCarouselHeight(){
        let contentViewBottomConstraint = NSLayoutConstraint(item: self, attribute: .bottom, relatedBy: .equal, toItem: mCollectionView!, attribute: .bottom, multiplier: 1, constant: 14)
        
        self.addConstraint(contentViewBottomConstraint)
    }
    
    func initCarouselTitle(){
        mTitleLabel = UILabel()
        mTitleLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.addSubview(mTitleLabel!)
        
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .leading, relatedBy: .equal, toItem: self, attribute: .leading, multiplier: 1, constant: 8)
        let titleLabelTopConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .top, relatedBy: .equal, toItem: self, attribute: .top, multiplier: 1, constant: 8)
        
        
        self.addConstraints([titleLabelLeadingConstraint, titleLabelTopConstraint])
    }
    
    class ProductCarousel {
        
        var mItems: [ProductCarouselItem]?
        var mTitle: String?
        var mSelectAllText: String?
        var mSelectAllActionUrl: String?
        
        init(products: [Product]?){
            guard let collectionProducts = products else {
                Logger.log("Could not unwrap products for carousel.")
                return
            }
            guard let title = collectionProducts[0].mCollection else {
                return
            }
            mTitle = title
            
            mItems = [ProductCarouselItem]()
            
            for product in collectionProducts {
                mItems?.append(ProductCarouselItem(product: product))
            }
        }
    }
    
    class ProductCarouselItem {
        
        var mFileName: String?
        var mTitle: String?
        
        init(product: Product?){
            guard let collectionProduct = product else {
                return
            }
            mFileName = collectionProduct.mFileName
            mTitle = collectionProduct.mColorDisplayName
        }
        
    }
    
    class ProductCarouselCollectionCell : UICollectionViewCell {
        
        var mImageView: UIImageView?
        var mLabel: UILabel?
        var mCarouselItem: ProductCarouselItem?
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            initView()
        }
        
        required init?(coder aDecoder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
        
        func initView(){
            initImage()
            initLabel()
        }
        
        func initImage(){
            mImageView = UIImageView()
            mImageView?.translatesAutoresizingMaskIntoConstraints = false
            
            mImageView?.isUserInteractionEnabled = true
            
            let imageViewClickedGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onImageViewClicked))
            
            mImageView?.addGestureRecognizer(imageViewClickedGestureRecognizer)
            self.contentView.addSubview(mImageView!)
            
            let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 0)
            let imageViewLeadingConstraint = NSLayoutConstraint(item: mImageView!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 0)
            let imageViewTrailingConstraint = NSLayoutConstraint(item: mImageView!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: 0)
            let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 108)
            
            self.contentView.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint, imageViewTrailingConstraint, imageViewHeightConstraint])
            
        }
        
        func initLabel(){
            mLabel = UILabel()
            //mLabel?.text = "TEST LABEL"
            mLabel?.textColor = UIColor.red
            mLabel?.translatesAutoresizingMaskIntoConstraints = false
            
            self.contentView.addSubview(mLabel!)
            
            let titleLabelTopConstraint = NSLayoutConstraint(item: mLabel!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 0)
            let titleLabelLeadingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 0)
            let titleLabelTrailingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: 0)
            let titleLabelBottomConstraint = NSLayoutConstraint(item: mLabel!, attribute: .bottom, relatedBy: .equal, toItem: self.contentView, attribute: .bottom, multiplier: 1, constant: 0)
            
            self.addConstraints([titleLabelTopConstraint, titleLabelLeadingConstraint, titleLabelTrailingConstraint, titleLabelBottomConstraint])
        }
        
        func bindCarouselItem(item: ProductCarouselItem?){
            mCarouselItem = item
            mLabel?.text = item?.mTitle
            guard let fileName = item?.mFileName else {
                Logger.log("Could not unwrap image file name in carousel binding.")
                return
            }
            let fileNameJPG = fileName + ".jpg"
            if let carouselItemData = loadCarouselItemData(fileName: fileNameJPG) {
                mImageView?.image = UIImage(data: carouselItemData)
            }
            
        }
        
        func loadCarouselItemData(fileName: String) -> Data? {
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
        
        @objc func onImageViewClicked(sender: UITapGestureRecognizer){
            handleImageClick(fileName: mCarouselItem?.mFileName)
        }
        
        func handleImageClick(fileName: String?)
        {
            //do work
            //NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
        }
        
    }
    
}
