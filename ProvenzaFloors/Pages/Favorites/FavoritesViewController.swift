//
//  FavoritesViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/18/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class FavoritesViewController : BaseViewController, UITableViewDelegate, UITableViewDataSource, IconClickListener {
    

    @IBOutlet weak var mFavoritesTableView: UITableView!
    
    var mFavorites : [Product]?
    
    var mNoFavoritesLabel : UILabel?
    var mNoFavoritesLabelConstraints : [NSLayoutConstraint]?
    
    override func viewDidLoad() {
        initFavoritesTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        self.title = "Your Favorites"
        mFavorites = FavoriteManager.getInstance()?.mFavorites
        mFavoritesTableView?.reloadData()
        
        if let favorites = mFavorites, favorites.count > 0 {
            removeNoFavoritesLabel()
        } else {
            initNoFavoritesLabel()
        }
        
    }
    
    func initNoFavoritesLabel() {
        
        if let favoritesLabel = mNoFavoritesLabel {
            return
        }
        
        mNoFavoritesLabel = UILabel()
        mNoFavoritesLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(mNoFavoritesLabel!)
        
        mNoFavoritesLabel?.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        mNoFavoritesLabel?.text = "You haven't saved any favorites yet."
        mNoFavoritesLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let centerXConstraint = NSLayoutConstraint(item: mNoFavoritesLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1, constant: 0)
        let centerYConstraint = NSLayoutConstraint(item: mNoFavoritesLabel!, attribute: .centerY, relatedBy: .equal, toItem: self.view, attribute: .centerY, multiplier: 1, constant: 0)
        
        mNoFavoritesLabelConstraints = [NSLayoutConstraint]()
        mNoFavoritesLabelConstraints?.append(centerXConstraint)
        mNoFavoritesLabelConstraints?.append(centerYConstraint)
        
        self.view.addConstraints([centerXConstraint, centerYConstraint])
        
    }
    
    func removeNoFavoritesLabel() {
        mNoFavoritesLabel?.removeFromSuperview()
        mNoFavoritesLabel = nil
        guard let constraints = mNoFavoritesLabelConstraints else {
            return
        }
        for constraint in constraints {
            self.view.removeConstraint(constraint)
        }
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
        favoriteCell.mIconClickListener = self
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
    
    func onShareIconClicked(image: UIImage?){
        guard let shareImage = image else {
            return
        }
        let controller = UIActivityViewController(activityItems: [shareImage], applicationActivities: nil)
        controller.popoverPresentationController?.sourceView = self.view
        controller.popoverPresentationController?.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
        self.present(controller, animated: true, completion: nil)

        
        
        
        
    }
    
    func onRemoveClicked(product: Product?) {
        let alert = UIAlertController(title: "Remove from Favorites?", message: "Are you sure you want to remove this product from your favorites list?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Yes", style: .default, handler: { action in
            FavoriteManager.getInstance()?.removeFavorite(product: product)
            self.mFavorites = FavoriteManager.getInstance()?.mFavorites
            self.mFavoritesTableView?.reloadData()
            if let favorites = self.mFavorites, favorites.count > 0 {
                self.removeNoFavoritesLabel()
            } else {
                self.initNoFavoritesLabel()
            }
        }))
        alert.addAction(UIAlertAction(title: "No", style: .cancel, handler: nil))
        
        self.present(alert, animated: true)
    }
    
}

class FavoritesCell : UITableViewCell {
    
    var mFavorite : Product?
    var mImageView : UIImageView?
    var mFavoriteIcon : UIImageView?
    var mShareIcon : UIImageView?
    var mTrashCanIcon : UIImageView?
    var mIconClickListener : IconClickListener?
    
    var mTitleLabel : UILabel?
    var mSkuLabel : UILabel?
    var mCollectionLabel : UILabel?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.selectionStyle = .none
        initImage()
        initIcons()
        initLabels()
        initCellHeight()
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
        guard let collection = mFavorite?.mCollection else {
            return
        }
        mCollectionLabel?.text = collection + " Collection"
        
        guard let fileName = mFavorite?.mFileName else {
            return
        }
        let fileNameJPG = fileName + ".jpg"
        guard let data = loadItemData(fileName: fileNameJPG) else {
            return
        }
        mImageView?.image = UIImage(data: data)
    }
    
    func initCellHeight() {
        let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mFavoriteIcon!, attribute: .bottom, multiplier: 1, constant: 0)
        self.contentView.addConstraint(cellBottomEdgeConstraint)
    }
    
    func initImage() {
        
        mImageView = UIImageView()
        mImageView?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mImageView!)
        
        mImageView?.isUserInteractionEnabled = true
        let imageViewGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onImageViewTapped))
        mImageView?.addGestureRecognizer(imageViewGestureTapRecognizer)
        
        let imageViewTopConstraint = NSLayoutConstraint(item: mImageView!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        let imageViewLeadingConstraint = NSLayoutConstraint(item: mImageView!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let imageViewHeightConstraint = NSLayoutConstraint(item: mImageView!, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 128)
        let imageViewWidthConstraint = NSLayoutConstraint(item: mImageView!, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: 101)
        
        
        self.contentView.addConstraints([imageViewTopConstraint, imageViewLeadingConstraint, imageViewHeightConstraint, imageViewWidthConstraint])
    }
    
    func initIcons() {
        
        mFavoriteIcon = UIImageView()
        mFavoriteIcon?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mFavoriteIcon!)
        mFavoriteIcon?.image = UIImage(named: "favoriteselected")
        
        let favoriteIconTopConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 8)
        let favoriteIconLeadingConstraint = NSLayoutConstraint(item: mFavoriteIcon!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 14)
        
        self.contentView.addConstraints([favoriteIconTopConstraint, favoriteIconLeadingConstraint])
        
        mShareIcon = UIImageView()
        mShareIcon?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mShareIcon!)
        mShareIcon?.image = UIImage(named: "share")
        
        mShareIcon?.isUserInteractionEnabled = true
        let shareGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onShareIconTapped))
        mShareIcon?.addGestureRecognizer(shareGestureTapRecognizer)
        
        let shareIconTopConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 8)
        let shareIconLeadingConstraint = NSLayoutConstraint(item: mShareIcon!, attribute: .leading, relatedBy: .equal, toItem: mFavoriteIcon, attribute: .trailing, multiplier: 1, constant: 10)
        
        self.contentView.addConstraints([shareIconTopConstraint, shareIconLeadingConstraint])
        
        mTrashCanIcon = UIImageView()
        mTrashCanIcon?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mTrashCanIcon!)
        mTrashCanIcon?.image = UIImage(named: "remove")
        
        mTrashCanIcon?.isUserInteractionEnabled = true
        let removeGestureTapRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onRemoveIconTapped))
        mTrashCanIcon?.addGestureRecognizer(removeGestureTapRecognizer)
        
        let trashCanIconTopConstraint = NSLayoutConstraint(item: mTrashCanIcon!, attribute: .top, relatedBy: .equal, toItem: mImageView, attribute: .bottom, multiplier: 1, constant: 8)
        let trashCanIconLeadingConstraint = NSLayoutConstraint(item: mTrashCanIcon!, attribute: .leading, relatedBy: .equal, toItem: mShareIcon, attribute: .trailing, multiplier: 1, constant: 10)
        
        self.contentView.addConstraints([trashCanIconTopConstraint, trashCanIconLeadingConstraint])
        
    }
    
    func initLabels() {
        mTitleLabel = UILabel()
        mTitleLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mTitleLabel!)
        
        mTitleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        mTitleLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let titleLabelCenterYConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .centerY, multiplier: 1, constant: -4)
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mTitleLabel!, attribute: .leading, relatedBy: .equal, toItem: mImageView, attribute: .trailing, multiplier: 1, constant: 24)
        
        self.contentView.addConstraints([titleLabelCenterYConstraint, titleLabelLeadingConstraint])
        
        mCollectionLabel = UILabel()
        mCollectionLabel?.translatesAutoresizingMaskIntoConstraints = false
        self.contentView.addSubview(mCollectionLabel!)
        
        mCollectionLabel?.font = UIFont.systemFont(ofSize: 11, weight: .light)
        mCollectionLabel?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let collectionLabelTopConstraint = NSLayoutConstraint(item: mCollectionLabel!, attribute: .top, relatedBy: .equal, toItem: mTitleLabel!, attribute: .bottom, multiplier: 1, constant: 2)
        let collectionLabelLeadingConstraint = NSLayoutConstraint(item: mCollectionLabel!, attribute: .leading, relatedBy: .equal, toItem: mImageView, attribute: .trailing, multiplier: 1, constant: 24)
        
        self.contentView.addConstraints([collectionLabelTopConstraint, collectionLabelLeadingConstraint])
        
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
    
    @objc func onShareIconTapped(sender: UITapGestureRecognizer) {
        guard let image = mImageView?.image else {
            return
        }
        mIconClickListener?.onShareIconClicked(image: image)
    }
    
    @objc func onRemoveIconTapped(sender: UITapGestureRecognizer) {
        mIconClickListener?.onRemoveClicked(product: mFavorite)
    }
    
    @objc func onImageViewTapped(sender: UITapGestureRecognizer) {
        //"pf://productViewController?sku=PRO2300"
        guard let sku = mFavorite?.mSKU else {
            return
        }
        let actionUrl = "pf://productViewController?sku=" + sku
        NavigationManager.getInstance()?.handleNavigationAction(actionUrl: actionUrl)
    }
}

protocol IconClickListener {
    func onShareIconClicked(image: UIImage?)
    
    func onRemoveClicked(product: Product?)
}
