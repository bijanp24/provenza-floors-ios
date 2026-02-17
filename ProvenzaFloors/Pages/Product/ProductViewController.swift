//
//  ProductViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/7/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import ImageScrollView

class ProductViewController : BaseViewController, CarouselImageClickListener {
    

    @IBOutlet weak var mScrollView: UIScrollView!
    
    @IBOutlet weak var mContentView: UIView!
    //var mScrollView : UIScrollView?
    //var mContentView : UIView?
    
    var mSpecsView : Specifications?
    var mProductCarouselView : ProductCarouselView?
    var mCollectionNameLabel : UILabel?
    var mImageView : UIImageView?
    
    var mImageScrollView : ImageScrollView?
    
    var mColorNameTextView : UILabel?
    var mSKUTextView : UILabel?
    var mExpandLabel : UILabel?
    //var mSpecsTextView : UITextView?
    
    //Testing
    var mTestImageView : UIImageView?
    var mTestImageView2 : UIImageView?
    
    var mSelectedProduct : Product?
    var mIsFavorited : Bool?
    var mProducts : [Product]?
    
    var mScrollViewHeight: CGFloat = 0
    var mSpecsViewExpandedHeight: CGFloat = 0
    
    var mFavoriteIcon: UIImageView?
    var mShareIcon: UIImageView?
    var mVideoIcon: UIImageView?
    var mExpandIcon: UIImageView?
    
    var mTrailingFavoriteConstraint: NSLayoutConstraint?
    var mLeadingShareConstraint: NSLayoutConstraint?
    
    var mProductImage : UIImage?
    
    //var mFavorite: UILabel?
    //var mShare: UILabel?

    
    //test value
    //let testSKU = "PRO2300"
    
    override func viewDidLoad() {
        guard let extras = mLaunchExtras else {
            return
        }
        let sku = extras["sku"] as? String
        mSelectedProduct = ProductManager.getInstance()?.getProductBySKU(sku: sku)
        let collectionName = mSelectedProduct?.mCollection
        guard let name = collectionName else {
            return
        }
        self.title = name + " Collection"
        mProducts = ProductManager.getInstance()?.getProductsByCollectionName(collectionName: collectionName)
        mIsFavorited = FavoriteManager.getInstance()?.isFavorited(product: mSelectedProduct)
        
        initTitleTextFields()
        //initImageScrollView()
        initImage()
        initFavoriteAndShareIcons()
        initSpecifications()
        initExpandLabel()
        initExpandIcon()
        initProductCarousel()
        initContentViewHeight()
        
        
        //initFavoritesAndShare()
        //initImage()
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
        mIsFavorited = FavoriteManager.getInstance()?.isFavorited(product: mSelectedProduct)
        if let isFavorited = mIsFavorited, isFavorited == true {
            mFavoriteIcon?.image = UIImage(named: "favoriteselected")
        } else {
            mFavoriteIcon?.image = UIImage(named: "favorite")
        }
        
    }
    //"SFUIText-Light", "SFUIText-Regular",
    
    func initTitleTextFields() {
        mColorNameTextView = UILabel()
        mColorNameTextView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mColorNameTextView!)
        
        let colorNameFont = UIFont(name: "SFUIText-Semibold", size: 16)
        mColorNameTextView?.font = colorNameFont
        //mColorNameTextView?.font = UIFont(name: font, size: 16)
        guard let colorNameFontSize = colorNameFont?.lineHeight else {
            return
        }
        mColorNameTextView?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        //let scale = UIScreen.main.scale
        let colorTopConstraint = NSLayoutConstraint(item: mColorNameTextView!, attribute: .top, relatedBy: .equal, toItem: mContentView, attribute: .top, multiplier: 1, constant: 12)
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
        let skuFont = UIFont(name: "SFUIText-Regular", size: 14)
        mSKUTextView?.font = skuFont
        guard let skuFontSize = skuFont?.lineHeight else {
            return
        }
        mSKUTextView?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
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
    
    func initImageScrollView() {
    
        mImageScrollView = ImageScrollView()
        mImageScrollView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mImageScrollView!)
    
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mImageScrollView!, attribute: .top, relatedBy: .equal, toItem: mSKUTextView, attribute: .bottom, multiplier: 1, constant: 8)
        let heightConstraint = NSLayoutConstraint(item: mImageScrollView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 375 )
        let widthConstraint = NSLayoutConstraint(item: mImageScrollView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 300)
        let centerConstraint = NSLayoutConstraint(item: mImageScrollView!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
    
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
        guard let image = UIImage(data: imageData) else {
            return
        }
        mImageScrollView?.layoutIfNeeded()
        mImageScrollView?.display(image: image)
        mProductImage = image
    
    }
    
    func initImage() {
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mImageView!)
        
        let scale = UIScreen.main.scale
        let topConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: mSKUTextView, attribute: .bottom, multiplier: 1, constant: 8)
        let heightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 375)
        let widthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 300)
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
        mProductImage = UIImage(data: imageData)
        mImageView?.image = mProductImage
        
        mImageView?.isUserInteractionEnabled = true
        
        let imageViewGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onImageClicked))
        mImageView?.addGestureRecognizer(imageViewGestureTapRecognizer)
        
    }
    /*
    func initFavoritesAndShare() {
        
        mFavorite = UILabel()
        mFavorite?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mFavorite!)
        
        let topFavoriteConstraint = NSLayoutConstraint(item: mFavorite!, attribute: .top, relatedBy: .equal, toItem: mImageScrollView!, attribute: .bottom, multiplier: 1, constant: 8)
        let trailingFavoriteConstraint = NSLayoutConstraint(item: mFavorite!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: -4)
        
        mContentView.addConstraints([topFavoriteConstraint, trailingFavoriteConstraint])
        
        
        if let isFavorited = mIsFavorited, isFavorited == true {
            mFavorite?.text = "Remove From Favorites"
        } else {
            mFavorite?.text = "Add To Favorites"
        }
        
        mFavorite?.isUserInteractionEnabled = true
        
        let favoriteGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onFavoriteClicked))
        mFavorite?.addGestureRecognizer(favoriteGestureTapRecognizer)
        
        mShare = UILabel()
        mShare?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mShare!)
        
        let topShareConstraint = NSLayoutConstraint(item: mShare!, attribute: .top, relatedBy: .equal, toItem: mImageScrollView!, attribute: .bottom, multiplier: 1, constant: 8)
        let leadingShareConstraint = NSLayoutConstraint(item: mShare!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 4)
        
        mContentView.addConstraints([topShareConstraint, leadingShareConstraint])
        
        mShare?.text = "Share"
        mShare?.isUserInteractionEnabled = true
        
        let shareGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onShareClicked))
        mShare?.addGestureRecognizer(shareGestureTapRecognizer)
        
    }
    */
    
    func initFavoriteAndShareIcons() {
        
        var trailingFavoriteConstant = -8
        var leadingShareConstant = 8
        var leadingVideoConstant = 30
        if (mSelectedProduct?.mB2BVideo) != nil {
            trailingFavoriteConstant = -30
            leadingShareConstant = -12
        }
        
        mFavoriteIcon = UIImageView()
        mFavoriteIcon?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mFavoriteIcon!)
        
        let topFavoriteConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 8)
        mTrailingFavoriteConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: CGFloat(trailingFavoriteConstant))
        
        mContentView.addConstraints([topFavoriteConstraint, mTrailingFavoriteConstraint!])
        
        if let isFavorited = mIsFavorited, isFavorited == true {
            mFavoriteIcon?.image = UIImage(named: "favoriteselected")
        } else {
            mFavoriteIcon?.image = UIImage(named: "favorite")
        }

        mFavoriteIcon?.isUserInteractionEnabled = true
        
        let favoriteGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onFavoriteClicked))
        mFavoriteIcon?.addGestureRecognizer(favoriteGestureTapRecognizer)
        
        mShareIcon = UIImageView()
        mShareIcon?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mShareIcon!)
        
        
        
        let topShareConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 8)
        mLeadingShareConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: CGFloat(leadingShareConstant))
        
        mContentView.addConstraints([topShareConstraint, mLeadingShareConstraint!])
        
        mShareIcon?.image = UIImage(named: "share")
        mShareIcon?.isUserInteractionEnabled = true
        
        let shareGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onShareClicked))
        mShareIcon?.addGestureRecognizer(shareGestureTapRecognizer)

        
        mVideoIcon = UIImageView()
        mVideoIcon?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mVideoIcon!)
            
        let topVideoConstraint = NSLayoutConstraint(item: mVideoIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 8)
        let leadingVideoConstraint = NSLayoutConstraint(item: mVideoIcon!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: CGFloat(leadingVideoConstant))
            
        mContentView.addConstraints([topVideoConstraint, leadingVideoConstraint])
        
        mVideoIcon?.image = UIImage(named: "video")
        mVideoIcon?.isUserInteractionEnabled = true
            
        let videoGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onVideoClicked))
        mVideoIcon?.addGestureRecognizer(videoGestureTapRecognizer)
        
        //if (mSelectedProduct?.mB2BVideo == nil || mSelectedProduct?.mB2BVideo == "") {
        //    mVideoIcon?.isHidden = true
        //}
        checkIfShowVideoIcon()

    }
    
    func checkIfShowVideoIcon() {
        if (mSelectedProduct?.mB2BVideo != nil && mSelectedProduct?.mB2BVideo != "") {
            mVideoIcon?.isHidden = false
            mContentView.removeConstraint(mTrailingFavoriteConstraint!)
            mContentView.removeConstraint(mLeadingShareConstraint!)
            mTrailingFavoriteConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: -30)
            mLeadingShareConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: -12)
            mContentView.addConstraints([mTrailingFavoriteConstraint!, mLeadingShareConstraint!])
        }
        else {
            mVideoIcon?.isHidden = true
            mContentView.removeConstraint(mTrailingFavoriteConstraint!)
            mContentView.removeConstraint(mLeadingShareConstraint!)
            mTrailingFavoriteConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: -8)
            mLeadingShareConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 8)
            mContentView.addConstraints([mTrailingFavoriteConstraint!, mLeadingShareConstraint!])
        }
    }
    
    func initSpecifications() {
        let width = UIScreen.main.bounds.size.width - 6;
        //let width = mContentView.bounds.width
        mSpecsView = Specifications(frame: CGRect(x: 0, y: 0, width: width, height: 0))
        
        //mSpecsView?.backgroundColor = UIColor.yellow
        
        mContentView.addSubview(mSpecsView!)
        mSpecsView?.translatesAutoresizingMaskIntoConstraints = false
        
        let topSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .top, relatedBy: .equal, toItem: mFavoriteIcon, attribute: .bottom, multiplier: 1, constant: 8)
        let widthSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .width, relatedBy: .equal, toItem: mContentView, attribute: .width, multiplier: 1, constant: 0)
        //let bottomSpecsConstraint = NSLayoutConstraint(item: mSpecsView!, attribute: .bottom, relatedBy: .equal, toItem: mScrollView, attribute: .bottom, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([topSpecsConstraint, widthSpecsConstraint])
        mSpecsView?.bindProduct(product: mSelectedProduct)
        guard let specsHeight = mSpecsView?.mHeight, let heightToExpand = mSpecsView?.mHeightToExpand else {
            return
        }
        mScrollViewHeight += specsHeight + 8 - heightToExpand
        
    }
    

    func initExpandIcon () {
        mExpandIcon = UIImageView()
        mExpandIcon?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mExpandIcon!)
        
        let topConstraint = NSLayoutConstraint(item: mExpandIcon!, attribute: .top, relatedBy: .equal, toItem: mSpecsView!, attribute: .bottom, multiplier: 1, constant: 4)
        //let centerConstraint = NSLayoutConstraint(item: mExpandIcon!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 36)
        let leadingConstraint = NSLayoutConstraint(item: mExpandIcon!, attribute: .leading, relatedBy: .equal, toItem: mExpandLabel!, attribute: .trailing, multiplier: 1, constant: 0)
        
        mContentView.addConstraints([topConstraint, leadingConstraint])
        
        mExpandIcon?.image = UIImage(named: "showmore")
        mExpandIcon?.isUserInteractionEnabled = true
        
        let expandLabelGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onExpandClicked))
        mExpandIcon?.addGestureRecognizer(expandLabelGestureRecognizer)
    }
    
    func initExpandLabel () {
        mExpandLabel = UILabel()
        mExpandLabel?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mExpandLabel!)
        
        let expandLabelFont = UIFont(name: "SFUIText-Light", size: 12)
        mExpandLabel?.font = expandLabelFont
        mExpandLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        guard let expandFontSize = expandLabelFont?.lineHeight else {
            return
        }
        
        let topConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .top, relatedBy: .equal, toItem: mSpecsView!, attribute: .bottom, multiplier: 1, constant: 8)
        let heightConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: expandFontSize)
        let centerXConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .centerX, relatedBy: .equal, toItem: mContentView, attribute: .centerX, multiplier: 1, constant: 0)
        //let trailingConstraint = NSLayoutConstraint(item: mExpandLabel!, attribute: .trailing, relatedBy: .equal, toItem: mExpandIcon!, attribute: .leading, multiplier: 1, constant: -2)
        
        mContentView.addConstraints([topConstraint, heightConstraint, centerXConstraint])
        
        mExpandLabel?.text = "Show More"
        mScrollViewHeight += expandFontSize + 8
        
        mExpandLabel?.isUserInteractionEnabled = true
        
        let expandLabelGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onExpandClicked))
        mExpandLabel?.addGestureRecognizer(expandLabelGestureRecognizer)
        
    }

    func initProductCarousel() {
        mProductCarouselView = ProductCarouselView()
        mProductCarouselView?.translatesAutoresizingMaskIntoConstraints = false
        mProductCarouselView?.mCarouselImageViewClickListener = self
        mContentView.addSubview(mProductCarouselView!)
        
        let topConstraint = NSLayoutConstraint(item: mProductCarouselView!, attribute: .top, relatedBy: .equal, toItem: mExpandIcon, attribute: .bottom, multiplier: 1, constant: 8)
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
    
    func onCarouselImageClicked(product: Product?) {
        guard let productFileName = product?.mFileName else {
            return
        }
        let productFileNameJPG = productFileName + ".jpg"
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: imageData)
        guard let image = UIImage(data: imageData) else {
            return
        }
        //mImageScrollView?.display(image: image)
        mProductImage = image
        
        mSelectedProduct = product
        
        mSpecsView?.clearSpecs()
        mSpecsView?.clearLabels()
        mSpecsView?.bindProduct(product: mSelectedProduct)
        
        mSKUTextView?.text = mSelectedProduct?.mSKU?.uppercased()
        mColorNameTextView?.text = mSelectedProduct?.mColorDisplayName?.uppercased()
        
        //mExpandLabel?.text = "Show More"
        
        
        
        mIsFavorited = FavoriteManager.getInstance()?.isFavorited(product: mSelectedProduct)
        
        if let isFavorited = mIsFavorited, isFavorited == true {
            mFavoriteIcon?.image = UIImage(named: "favoriteselected")
        } else {
            mFavoriteIcon?.image = UIImage(named: "favorite")
        }
        
        mExpandIcon?.image = UIImage(named: "showmore")
        mExpandLabel?.text = "Show More"
        
        checkIfShowVideoIcon()
        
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
 
    @objc func onExpandClicked(sender: UITapGestureRecognizer) {
        guard let height = mSpecsView?.mHeightToExpand else {
            return
        }
        if let isExpanded = mSpecsView?.mIsExpanded, isExpanded == true {
            mSpecsView?.contractView()
            mExpandIcon?.image = UIImage(named: "showmore")
            mExpandLabel?.text = "Show More"
            //mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
            //let bottomOffset = CGPoint(x: 0, y: mScrollView.contentSize.height - mScrollView.bounds.size.height)
            //mScrollView.setContentOffset(bottomOffset, animated: true)
        } else {
            mSpecsView?.expandView()
            mExpandIcon?.image = UIImage(named: "showless")
            mExpandLabel?.text = "Show Less"
            //mScrollView.contentSize = CGSize(width: self.view.bounds.width, height: mScrollViewHeight)
            //let bottomOffset = CGPoint(x: 0, y: mScrollView.contentSize.height - mScrollView.bounds.size.height)
            //mScrollView.setContentOffset(bottomOffset, animated: true)
            //mScrollView.setContentOffset(CGPoint(x: 0, y: mScrollView.contentSize.height ), animated: true)
        }
    }
    
    @objc func onFavoriteClicked(sender: UITapGestureRecognizer) {
        
        if let isFavorite = mIsFavorited, isFavorite == true {
            if let favoriteToRemove = mSelectedProduct {
                FavoriteManager.getInstance()?.removeFavorite(product: favoriteToRemove)
                mIsFavorited = false
                mFavoriteIcon?.image = UIImage(named: "favorite")
                //mFavorite?.text = "Add To Favorites"
            }
        } else {
            if let favoriteToAdd = mSelectedProduct {
                FavoriteManager.getInstance()?.addFavorite(product: favoriteToAdd)
                mIsFavorited = true
                mFavoriteIcon?.image = UIImage(named: "favoriteselected")
                //mFavorite?.text = "Remove From Favorites"
            }
        }
    }
    
    @objc func onShareClicked(sender: UITapGestureRecognizer) {
        
        guard let image = mProductImage else {
            return
        }
        let controller = UIActivityViewController(activityItems: [image], applicationActivities: nil)
        controller.popoverPresentationController?.sourceView = self.view
        controller.popoverPresentationController?.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
        self.present(controller, animated: true, completion: nil)
        
        /*
        if let popOver = controller.popoverPresentationController {
            popOver.sourceView = self.view
        }
        */
    }
    
    @objc func onVideoClicked(sender: UITapGestureRecognizer) {
        
        guard let b2bUrl = mSelectedProduct?.mB2BVideo else {
            return
        }
        
        let stringUrl = "https://provenzafloors.com/" + b2bUrl
        
        guard let url = URL(string: stringUrl) else {
            return
        }
        
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    @objc func onImageClicked(sender: UITapGestureRecognizer) {
        //let imageView = sender.view as! UIImageView
        guard let productFileName = mSelectedProduct?.mFileName else {
            return
        }
        let productFileNameJPG = productFileName + "_lb.jpg"
        guard let imageData = loadItemData(fileName: productFileNameJPG) else {
            return
        }
        //mImageView?.image = UIImage(data: imageData)
        
        let newImageView = UIImageView(image: UIImage(data: imageData))
        newImageView.frame = UIScreen.main.bounds
        newImageView.backgroundColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.7)
        newImageView.contentMode = .scaleAspectFit
        newImageView.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissFullscreenImage))
        newImageView.addGestureRecognizer(tap)
        self.view.addSubview(newImageView)
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
    }
    
    @objc func dismissFullscreenImage(_ sender: UITapGestureRecognizer) {
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        sender.view?.removeFromSuperview()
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
    var mWidth : CGFloat = 0
    var mIsExpanded : Bool?
    var mBottomConstraint : NSLayoutConstraint?
    
    //mSpecsView = Specifications(frame: CGRect(x: 0, y: 0, width: width, height: 0))
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        mWidth = frame.width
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
    
    func clearSpecs() {
        mSpecs?.removeAll()
    }
    
    func initSpecs() {
        mSpecs = [(title: String?, line1: String?, line2: String?)]()
        guard let product = mProduct else {
            return
        }
        if let availability = product.mAvailability, !availability.isEmpty {
            mSpecs?.append((title: "AVAILABILITY", line1: availability, line2: nil))
        }
        if let species = product.mSpecie, !species.isEmpty {
            mSpecs?.append((title: "SPECIES", line1: species, line2: nil))
        }
        if let style = product.mDescription, !style.isEmpty {
            mSpecs?.append((title: "STYLE", line1: style, line2: nil))
        }
        if let grade = product.mGrade, !grade.isEmpty {
            mSpecs?.append((title: "GRADE", line1: grade, line2: nil))
        }
        if let width = product.mDisplayWidth, let length = product.mDisplayLength, let thickness = product.mDisplayThickness, !width.isEmpty, !length.isEmpty, !thickness.isEmpty {
            let dimensions = width + " (W) \u{00D7} " + length + " (L) \u{00D7} " + thickness + " (TH)"
            mSpecs?.append((title: "DIMENSIONS", line1: dimensions, line2: nil))
        }
        if let wearLayer = product.mWearLayer, !wearLayer.isEmpty {
            mSpecs?.append((title: "WEAR LAYER", line1: wearLayer, line2: nil))
        }
        if let wearRating = product.mWearRating, !wearRating.isEmpty {
            mSpecs?.append((title: "WEAR RATING", line1: wearRating, line2: nil))
        }
        if let surfaceStyle = product.mSurfaceStyle, !surfaceStyle.isEmpty {
            mSpecs?.append((title: "SURFACE STYLE", line1: surfaceStyle, line2: nil))
        }
        if let finish = product.mFinishType, !finish.isEmpty {
            mSpecs?.append((title: "FINISH", line1: finish, line2: nil))
        }
        if let edgeStyle = product.mEdgeStyle, !edgeStyle.isEmpty {
            mSpecs?.append((title: "EDGE STYLE", line1: edgeStyle, line2: nil))
        }
        if let underlayment = product.mUnderlayment, !underlayment.isEmpty {
            mSpecs?.append((title: "UNDERLAYMENT", line1: underlayment, line2: nil))
        }
        if let construction = product.mConstructionType, !construction.isEmpty {
            mSpecs?.append((title: "CONSTRUCTION", line1: construction, line2: nil))
        }
        if let lockingSystem = product.mLockingSystem, !lockingSystem.isEmpty {
            mSpecs?.append((title: "LOCKING SYSTEM", line1: lockingSystem, line2: nil))
        }
        if let installation = product.mInstallType, !installation.isEmpty {
            mSpecs?.append((title: "INSTALLATION", line1: installation, line2: nil))
        }
        if let residentialWarranty = product.mResidentialWarranty, !residentialWarranty.isEmpty {
            if let commercialWarranty = product.mCommercialWarranty, !commercialWarranty.isEmpty {
                    mSpecs?.append((title: "WARRANTY", line1: residentialWarranty, line2: commercialWarranty))
            } else {
                mSpecs?.append((title: "WARRANTY", line1: residentialWarranty, line2: nil))
            }
        }
        if let certifications = product.mCertifications, !certifications.isEmpty {
            mSpecs?.append((title: "CERTIFICATIONS", line1: certifications, line2: nil))
        }
        if let coverage = product.mCoverage, !coverage.isEmpty {
            mSpecs?.append((title: "COVERAGE", line1: coverage, line2: nil))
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
    
    func clearLabels() {
        self.subviews.forEach({ $0.removeFromSuperview() })
        guard let oldBottomConstraint = mBottomConstraint else {
            return
        }
        removeConstraint(oldBottomConstraint)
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
                //titleLabel.backgroundColor = UIColor.yellow
                titleLabel.translatesAutoresizingMaskIntoConstraints = false
                self.addSubview(titleLabel)
                
                let titleFont = UIFont(name: "SFUIText-Semibold", size: 14)
                titleLabel.font = titleFont
                guard let titleLabelFontSize = titleFont?.lineHeight else {
                    return
                }
                titleLabel.textAlignment = .center
                
                titleLabel.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
                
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
                let titleWidthConstraint = NSLayoutConstraint(item: titleLabel, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mWidth)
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
                //dataLine1Label.backgroundColor = UIColor.yellow
                dataLine1Label.translatesAutoresizingMaskIntoConstraints = false
                self.addSubview(dataLine1Label)
                
                dataLine1Label.textAlignment = .center
                
                
                let dataLine1Font = UIFont(name: "SFUIText-Regular", size: 14)
                dataLine1Label.font = dataLine1Font
                guard let dataLine1LabelFontSize = dataLine1Font?.lineHeight else {
                    return
                }
                
                dataLine1Label.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
                
                let dataLine1TopConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .top, relatedBy: .equal, toItem: titleLabel, attribute: .bottom, multiplier: 1, constant: 2)
                
                
                let dataLine1HeightConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .height, relatedBy: .greaterThanOrEqual, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: dataLine1LabelFontSize)
                
                
                let dataLine1WidthConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mWidth)
                let dataLine1CenterConstraint = NSLayoutConstraint(item: dataLine1Label, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0)
                
                
                self.addConstraints([dataLine1TopConstraint, dataLine1HeightConstraint, dataLine1WidthConstraint, dataLine1CenterConstraint])
                
                dataLine1Label.text = line1
                dataLine1Label.lineBreakMode = .byWordWrapping
                dataLine1Label.numberOfLines = 0
                dataLine1Label.heightAnchor.constraint(greaterThanOrEqualToConstant: 20).isActive = true
                mLabels?.append(dataLine1Label)
                mHeight += dataLine1LabelFontSize + 8
                mLabelHeights?.append(dataLine1LabelFontSize + 8)
                
                //mLabels?[currentIndex] = UILabel()
                //do work
                currentIndex += 1
                
                if let line2 = spec.line2 {
                    
                    let dataLine2Label = UILabel()
                    //dataLine2Label.backgroundColor = UIColor.yellow
                    dataLine2Label.translatesAutoresizingMaskIntoConstraints = false
                    
                    dataLine2Label.textAlignment = .center
                    
                    let dataLine2Font = UIFont(name: "SFUIText-Regular", size: 14)
                    dataLine2Label.font = dataLine2Font
                    guard let dataLine2LabelFontSize = dataLine2Font?.lineHeight else {
                        return
                    }
                    
                    dataLine2Label.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
                    
                    let dataLine2TopConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .top, relatedBy: .equal, toItem: dataLine1Label, attribute: .bottom, multiplier: 1, constant: 2)
                    
                    let dataLine2HeightConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: dataLine2LabelFontSize)
                     
                    let dataLine2WidthConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .width, relatedBy: .greaterThanOrEqual, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: mWidth)
                    let dataLine2CenterConstraint = NSLayoutConstraint(item: dataLine2Label, attribute: .centerX, relatedBy: .equal, toItem: self, attribute: .centerX, multiplier: 1, constant: 0)
                    
                    self.addSubview(dataLine2Label)
                    self.addConstraints([dataLine2TopConstraint, dataLine2HeightConstraint, dataLine2WidthConstraint, dataLine2CenterConstraint])
                    
                    dataLine2Label.text = line2
                    dataLine2Label.lineBreakMode = .byWordWrapping
                    dataLine2Label.numberOfLines = 0
                    dataLine2Label.heightAnchor.constraint(greaterThanOrEqualToConstant: 20).isActive = true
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
    var mCarouselImageViewClickListener : CarouselImageClickListener?
    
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
            cell.mCarouselImageClickListener = mCarouselImageViewClickListener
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
        guard let title = carousel.mTitle else {
            return
        }
        mTitleLabel?.text = "Other Colors in " + title
    }
    
    func initCollectionView() {
        let collectionViewFlowLayout = UICollectionViewFlowLayout()
        collectionViewFlowLayout.scrollDirection = .horizontal
        collectionViewFlowLayout.itemSize = CGSize(width: 101, height: 146)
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
        let collectionViewHeightConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 146)
        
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
        
        mTitleLabel?.font = UIFont(name: "SFUIText-Semibold", size: 14)
        mTitleLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        self.addSubview(mTitleLabel!)
        
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .leading, relatedBy: .equal, toItem: self, attribute: .leading, multiplier: 1, constant: 14)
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
        var mProduct: Product?
        
        init(product: Product?){
            guard let collectionProduct = product else {
                return
            }
            mFileName = collectionProduct.mFileName
            mTitle = collectionProduct.mColorDisplayName
            mProduct = product
        }
        
    }
    
    class ProductCarouselCollectionCell : UICollectionViewCell {
        
        var mImageView: UIImageView?
        var mLabel: UILabel?
        var mCarouselItem: ProductCarouselItem?
        var mCarouselImageClickListener: CarouselImageClickListener?
        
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
            let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 126)
            
            self.contentView.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint, imageViewTrailingConstraint, imageViewHeightConstraint])
            
        }
        
        func initLabel(){
            mLabel = UILabel()
            //mLabel?.text = "TEST LABEL"
            mLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
            mLabel?.translatesAutoresizingMaskIntoConstraints = false
            
            self.contentView.addSubview(mLabel!)
            
            mLabel?.font = UIFont(name: "SFUIText-Regular", size: 13)
            mLabel?.lineBreakMode = .byWordWrapping
            mLabel?.numberOfLines = 0
            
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
            handleImageClick(product: mCarouselItem?.mProduct)
        }
        
        func handleImageClick(product: Product?)
        {
            mCarouselImageClickListener?.onCarouselImageClicked(product: product)
        }
        
    }
    
}

protocol CarouselImageClickListener {
    
    func onCarouselImageClicked(product: Product?)
    
}
