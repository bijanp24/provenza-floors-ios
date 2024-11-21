//
//  CollectionViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class CollectionViewController : BaseViewController, UICollectionViewDelegate, UICollectionViewDataSource {
    
    var mCollectionItems : [HomepageItem]?
    var mCollectionView: UICollectionView?
    
    override func viewDidLoad() {
        guard let extras = mLaunchExtras else {
            return
        }
        let flooringType = extras["flooringtype"] as? String
        guard let type = flooringType else {
            return
        }
        self.title = "Showing All " + type + " Collections"
        
        mCollectionItems = HomepageManager.getInstance()?.getHomepageCellsByTitle(title: flooringType)
        
        initCollectionView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: false)
    }
    
    override func isInsideNavigationController() -> Bool? {
        return true
    }
    
    override func getNavigationController() -> UINavigationController? {
        return self.navigationController
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let productCount = mCollectionItems?.count else {
            return 0
        }
        
        return productCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionCell", for: indexPath) as? CollectionCell else {
            return UICollectionViewCell()
        }
        
        if let collectionItem = mCollectionItems?[indexPath.row] {
            cell.bindItem(item: collectionItem)
        }

        return cell
    }
    
    func initCollectionView() {
        let collectionViewFlowLayout = UICollectionViewFlowLayout()
        collectionViewFlowLayout.scrollDirection = .vertical
        collectionViewFlowLayout.itemSize = CGSize(width: 112, height: 182)
        collectionViewFlowLayout.minimumInteritemSpacing = 9
        collectionViewFlowLayout.minimumLineSpacing = 9
       
        mCollectionView = UICollectionView(frame: self.view.frame, collectionViewLayout: collectionViewFlowLayout)
        mCollectionView?.translatesAutoresizingMaskIntoConstraints = false
        
        mCollectionView?.delegate = self
        mCollectionView?.dataSource = self

        self.view.addSubview(mCollectionView!)
        
        let collectionViewLeadingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .leading, relatedBy: .equal, toItem: self.view, attribute: .leading, multiplier: 1, constant: 28)
        let collectionViewTrailingConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .trailing, relatedBy: .equal, toItem: self.view, attribute: .trailing, multiplier: 1, constant: -28)
        let collectionViewTopConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .top, relatedBy: .equal, toItem: self.topLayoutGuide, attribute: .bottom, multiplier: 1, constant: 28)
        //let collectionViewHeightConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 128)
        let collectionViewBottomConstraint = NSLayoutConstraint(item: mCollectionView!, attribute: .bottom, relatedBy: .equal, toItem: self.bottomLayoutGuide, attribute: .top, multiplier: 1, constant: 0)
        
        self.view.addConstraints([collectionViewLeadingConstraint, collectionViewTrailingConstraint, collectionViewTopConstraint, collectionViewBottomConstraint])
        
        mCollectionView?.register(CollectionCell.self, forCellWithReuseIdentifier: "CollectionCell")
        
        mCollectionView?.backgroundColor = UIColor.white
        mCollectionView?.showsVerticalScrollIndicator = false
        //mCollectionView?.showsHorizontalScrollIndicator = false
    }
    
    class CollectionCell : UICollectionViewCell {
     
        var mImageView : UIImageView?
        var mLabel : UILabel?
        var mCollectionItem : HomepageItem?
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            initImage()
            initLabel()
        }
        
        required init?(coder aDecoder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
        
        func bindItem(item: HomepageItem?) {
            mCollectionItem = item
            guard let fileName = item?.mFileName else {
                return
            }
            if let data = loadItemData(fileName: fileName) {
                mImageView?.image = UIImage(data: data)
            }
            
            mLabel?.text = item?.mTitle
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
            let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 140)
            
            self.contentView.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint, imageViewTrailingConstraint, imageViewHeightConstraint])
            
        }
        
        func initLabel(){
            mLabel = UILabel()
            //mLabel?.text = "TEST LABEL"
            mLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
            mLabel?.translatesAutoresizingMaskIntoConstraints = false
            
            mLabel?.font = UIFont(name: "SFUIText-Regular", size: 13)
            mLabel?.lineBreakMode = .byWordWrapping
            mLabel?.numberOfLines = 0
            
            self.contentView.addSubview(mLabel!)
            
            let titleLabelTopConstraint = NSLayoutConstraint(item: mLabel!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 0)
            let titleLabelLeadingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 0)
            let titleLabelTrailingConstraint = NSLayoutConstraint(item: mLabel!, attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .trailing, multiplier: 1, constant: 0)
            let titleLabelBottomConstraint = NSLayoutConstraint(item: mLabel!, attribute: .bottom, relatedBy: .equal, toItem: self.contentView, attribute: .bottom, multiplier: 1, constant: 0)
            
            self.addConstraints([titleLabelTopConstraint, titleLabelLeadingConstraint, titleLabelTrailingConstraint, titleLabelBottomConstraint])
        }
        
        @objc func onImageViewClicked(sender: UITapGestureRecognizer) {
            handleImageClick(actionUrl: mCollectionItem?.mActionUrl)
        }
        
        func handleImageClick(actionUrl: String?)
        {
            NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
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
    
}
