//
//  CarouselHomePageCell.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/31/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class CarouselHomePageCell : HomePageCell, UICollectionViewDelegate, UICollectionViewDataSource {
    

    //var mImageSources: []
    var mTitleLabel: UILabel?
    var mSelectAllLabel: UILabel?
    var mCollectionView: UICollectionView?
    var mCarousel: Carousel?
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        initCarousel()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func initCarousel(){
        initCarouselTitle()
        initCarouselSelectAll()
        initCollectionView()
        initCarouselHeight()
        //self.contentView.backgroundColor = UIColor.blue
    }
    
    override func bindCellModel(cellModel: HomePageCellModel) {
        var carousel = Carousel(cellData: cellModel.mCellData)
        mCarousel = carousel
        
        guard let title = carousel.mTitle else {
            return
        }
        
        mTitleLabel?.text = title + " Collections"
        mSelectAllLabel?.text = carousel.mSelectAllText
        mCollectionView?.reloadData()
    }
    
    func initCollectionView(){
        let collectionViewFlowLayout = UICollectionViewFlowLayout()
        collectionViewFlowLayout.scrollDirection = .horizontal
        collectionViewFlowLayout.itemSize = CGSize(width: 101, height: 166)
        collectionViewFlowLayout.minimumInteritemSpacing = 9
        collectionViewFlowLayout.minimumLineSpacing = 9
        let debugFrame = self.contentView.frame
        mCollectionView = UICollectionView(frame: self.contentView.frame, collectionViewLayout: collectionViewFlowLayout)
        mCollectionView?.translatesAutoresizingMaskIntoConstraints = false
        
        mCollectionView?.delegate = self
        mCollectionView?.dataSource = self
        
        self.contentView.addSubview(mCollectionView!)
        
        let collectionViewLeadingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 14)
        let collectionViewTrailingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: -14)
        let collectionViewTopConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .top, relatedBy: .equal, toItem: mTitleLabel!, attribute: .bottom, multiplier: 1, constant: 11)
        let collectionViewHeightConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 166)
        
        self.contentView.addConstraints([collectionViewLeadingConstraint, collectionViewTrailingConstraint, collectionViewTopConstraint, collectionViewHeightConstraint])
        
        mCollectionView?.register(CarouselCollectionCell.self, forCellWithReuseIdentifier: "CarouselCell")
        
        mCollectionView?.backgroundColor = UIColor.white
        mCollectionView?.showsHorizontalScrollIndicator = false
        
    }
    
    func initCarouselHeight(){
        let contentViewBottomConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mCollectionView!, attribute: .bottom, multiplier: 1, constant: 14)
        
        self.contentView.addConstraint(contentViewBottomConstraint)
    }
    
    func initCarouselSelectAll(){
        mSelectAllLabel = UILabel()
        mSelectAllLabel?.translatesAutoresizingMaskIntoConstraints = false
        mSelectAllLabel?.isUserInteractionEnabled = true
        
        let selectAllClickedGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onSelectAllClicked))
        
        mSelectAllLabel?.addGestureRecognizer(selectAllClickedGestureRecognizer)
        
        self.contentView.addSubview(mSelectAllLabel!)
        
        mSelectAllLabel?.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        mSelectAllLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let actionButtonTrailingConstraint = NSLayoutConstraint(item: mSelectAllLabel!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: -14)
        let actionButtonTopConstraint = NSLayoutConstraint(item: mSelectAllLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        
        self.contentView.addConstraints([actionButtonTrailingConstraint, actionButtonTopConstraint])
        
    }
    
    func initCarouselTitle(){
        mTitleLabel = UILabel()
        mTitleLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mTitleLabel!)
        
        mTitleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        mTitleLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 14)
        let titleLabelTopConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        
        
        self.contentView.addConstraints([titleLabelLeadingConstraint, titleLabelTopConstraint])
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let itemCount = mCarousel?.mItems?.count else {
            return 0
        }
        
        return itemCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CarouselCell", for: indexPath) as? CarouselCollectionCell else{
            return UICollectionViewCell()
        }
        
        if let carouselItems = mCarousel?.mItems{
            cell.bindCarouselItem(item: carouselItems[indexPath.row])
        }
        
        return cell
    }
    
    @objc func onSelectAllClicked(sender:UITapGestureRecognizer){
        processActionUrl(actionUrl: mCarousel?.mSelectAllActionUrl)
    }
    
    func processActionUrl(actionUrl: String?){
        NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
    }
    
}

class Carousel {
    
    var mItems: [CarouselItem]?
    var mTitle: String?
    var mSelectAllText: String?
    var mSelectAllActionUrl: String?
    
    init(cellData: [String: Any]?){
        guard let data = cellData else {
            Logger.log("Could not unwrap cell data dictionary for carousel.")
            return
        }
        mTitle = data["title"] as? String
        mSelectAllText = data["selectAllText"] as? String
        mSelectAllActionUrl = data["selectAllActionUrl"] as? String
        
        guard let itemData = data["items"] as? [[String: Any]] else {
            Logger.log("Could not unwrap itemData array in Carousel init")
            return
        }
        
        mItems = [CarouselItem]()
        
        for datum in itemData {
            mItems?.append(CarouselItem(itemData: datum))
        }
        
    }
    
}

class CarouselItem {
    
    var mFileName: String?
    var mTitle: String?
    var mActionUrl: String?
    
    init(itemData: [String: Any]?){
        guard let data = itemData else {
            Logger.log("Could not unwrap itemData in carousel item.")
            return
        }
        mFileName = data["fileName"] as? String
        mTitle = data["title"] as? String
        mActionUrl = data["actionUrl"] as? String
    }
    
}

class CarouselCollectionCell : UICollectionViewCell {
    
    var mImageView: UIImageView?
    var mLabel: UILabel?
    var mCarouselItem: CarouselItem?
    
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
        
        mLabel?.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        mLabel?.lineBreakMode = .byWordWrapping
        mLabel?.numberOfLines = 0
        
        let titleLabelTopConstraint = NSLayoutConstraint(item: mLabel!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 0)
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 0)
        let titleLabelTrailingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: 0)
        let titleLabelBottomConstraint = NSLayoutConstraint(item: mLabel!, attribute: .bottom, relatedBy: .equal, toItem: self.contentView, attribute: .bottom, multiplier: 1, constant: 0)
        
        self.addConstraints([titleLabelTopConstraint, titleLabelLeadingConstraint, titleLabelTrailingConstraint, titleLabelBottomConstraint])
    }
    
    func bindCarouselItem(item: CarouselItem?){
        mCarouselItem = item
        mLabel?.text = item?.mTitle
        guard let fileName = item?.mFileName else {
            Logger.log("Could not unwrap image file name in carousel binding.")
            return
        }
        //get file path
        if let carouselItemData = loadCarouselItemData(fileName: fileName) {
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
        handleImageClick(actionUrl: mCarouselItem?.mActionUrl)
    }
    
    func handleImageClick(actionUrl: String?)
    {
        NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
    }
    
}


/*
{
    "type": "Carousel",
    "title": "My Carousel",
    "selectAllText": "Browse All",
    "selectAllActionUrl": "",
    "items": [{
    "fileName": "HPSlider1.jpg",
    "title": "Image One",
    "actionUrl": "pf://productViewController?name=Image One"
    },
    {
    "fileName": "HPSlider2.jpg",
    "title": "Image Two",
    "actionUrl": "pf://productViewController?name=Image Two"
    },
    {
    "fileName": "HPSlider3.jpg",
    "title": "Image Three",
    "actionUrl": "pf://productViewController?name=Image Three"
    }, {
    "fileName": "HPSlider1.jpg",
    "title": "Image One",
    "actionUrl": "pf://productViewController?name=Image One"
    },
    {
    "fileName": "HPSlider2.jpg",
    "title": "Image Two",
    "actionUrl": "pf://productViewController?name=Image Two"
    },
    {
    "fileName": "HPSlider3.jpg",
    "title": "Image Three",
    "actionUrl": "pf://productViewController?name=Image Three"
    }, {
    "fileName": "HPSlider1.jpg",
    "title": "Image One",
    "actionUrl": "pf://productViewController?name=Image One"
    },
    {
    "fileName": "HPSlider2.jpg",
    "title": "Image Two",
    "actionUrl": "pf://productViewController?name=Image Two"
    },
    {
    "fileName": "HPSlider3.jpg",
    "title": "Image Three",
    "actionUrl": "pf://productViewController?name=Image Three"
    }, {
    "fileName": "HPSlider1.jpg",
    "title": "Image One",
    "actionUrl": "pf://productViewController?name=Image One"
    },
    {
    "fileName": "HPSlider2.jpg",
    "title": "Image Two",
    "actionUrl": "pf://productViewController?name=Image Two"
    },
    {
    "fileName": "HPSlider3.jpg",
    "title": "Image Three",
    "actionUrl": "pf://productViewController?name=Image Three"
    }
    ]
}
 */
