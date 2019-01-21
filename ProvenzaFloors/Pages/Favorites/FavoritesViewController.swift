//
//  FavoritesViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class FavoritesViewController : BaseViewController, UITableViewDelegate, UITableViewDataSource {
    

    @IBOutlet weak var mFavoritesTableView: UITableView!
    
    var mFavorites : [Product]?
    
    override func viewDidLoad() {
        initFavoritesTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        mFavorites = FavoriteManager.getInstance()?.mFavorites
        mFavoritesTableView?.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let favorites = mFavorites else {
            return 0
        }
        
        return favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let favoriteCell = tableView.dequeueReusableCell(withIdentifier: "FavoritesCell", for: indexPath) as? FavoritesCell else {
            return UITableViewCell()
        }
        
        favoriteCell.bindFavorite(favorite: mFavorites?[indexPath.row])
        return favoriteCell
        
    }
    
    func initFavoritesTableView() {
        mFavoritesTableView?.separatorStyle = .none
        mFavoritesTableView.delegate = self
        mFavoritesTableView.dataSource = self
        mFavoritesTableView?.allowsSelection = false
        mFavoritesTableView?.register(FavoritesCell.self, forCellReuseIdentifier: "FavoritesCell")
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    override func isInsideNavigationController() -> Bool? {
        return true
    }
    
    override func getNavigationController() -> UINavigationController? {
        return self.navigationController
    }
    
}

class FavoritesCell : UITableViewCell {
    
    var mFavorite : Product?
    var mImageView : UIImageView?
    var mTitleLabel : UILabel?
    var mSkuLabel : UILabel?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.selectionStyle = .none
        initImage()
        initLabels()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func bindFavorite(favorite: Product?) {
        guard let favoritedProduct = favorite else {
            return
        }
        mFavorite = favoritedProduct
        
        mTitleLabel?.text = mFavorite?.mColorDisplayName
        mSkuLabel?.text = mFavorite?.mSKU
        
        guard let fileName = mFavorite?.mFileName else {
            return
        }
        let fileNameJPG = fileName + ".jpg"
        guard let data = loadItemData(fileName: fileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: data)
    }
    
    func initImage() {
        
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mImageView!)
        
        let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        let imageViewLeadingConstraint = NSLayoutConstraint(item: mImageView!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 128)
        let imageViewWidthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101)
        let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mImageView!, attribute: .bottom, multiplier: 1, constant: 0)
        
        self.contentView.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint, imageViewHeightConstraint, imageViewWidthConstraint, cellBottomEdgeConstraint])
    }
    
    func initLabels() {
        mTitleLabel = UILabel()
        mTitleLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mTitleLabel!)
        
        let titleLabelTopConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .leading, relatedBy: .equal, toItem: mImageView, attribute: .trailing, multiplier: 1, constant: 24)
        
        self.contentView.addConstraints([titleLabelTopConstraint, titleLabelLeadingConstraint])
        
        mSkuLabel = UILabel()
        mSkuLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mSkuLabel!)
        
        let skuLabelTopConstraint = NSLayoutConstraint(item: mSkuLabel!, attribute: .top, relatedBy: .equal, toItem: mTitleLabel!, attribute: .bottom, multiplier: 1, constant: 8)
        let skuLabelLeadingConstraint = NSLayoutConstraint(item: mSkuLabel!, attribute: .leading, relatedBy: .equal, toItem: mImageView, attribute: .trailing, multiplier: 1, constant: 24)
        
        self.contentView.addConstraints([skuLabelTopConstraint, skuLabelLeadingConstraint])
        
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
