//
//  DealerDetailCell.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/6/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import MapKit

class DealerDetailCell : UITableViewCell {
    
    var mDealer: Dealer?
    var mIsSelected: Bool?
    var mDealerNameLabel: UILabel?
    var mAddressLabel: UILabel?
    var mPhoneLabel: UILabel?
    var mFacebookImageView: UIImageView?
    var mDirectionsImageView: UIImageView?
    var mPhoneImageView: UIImageView?
    var mWebsiteImageView: UIImageView?
    var mImageViewArray: [UIImageView]?
    var mConstraints: [NSLayoutConstraint]?
    
    /*
    func bindCellModel(dealer: Dealer?) {
        mDealer = dealer
        mDealerNameLabel?.text = dealer?.mBusinessName
        mAddressLabel?.text = dealer?.mAddress
        mPhoneLabel?.text = dealer?.mPhone
    }
    */
    func bindCellModel(dealer: Dealer?, isSelected: Bool?) {
        mDealer = dealer
        mIsSelected = isSelected
        if let dealerIsSelected = mIsSelected {
            initBackgroundColor(isSelected: dealerIsSelected)
        }
        mDealerNameLabel?.text = dealer?.mBusinessName
        initAddress(dealer: dealer)
        mPhoneLabel?.text = dealer?.mPhone
        initImageViewArray()
        initImageViewConstraints()
        initCellHeight()
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.selectionStyle = .none
        mConstraints = [NSLayoutConstraint]()
        initImageViews()
        initLabels()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func initAddress(dealer: Dealer?) {
        guard let address = dealer?.mAddress, let address2 = dealer?.mAddress2, let city = dealer?.mCity, let zip = dealer?.mZip, let state = dealer?.mState else {
            return
        }
        var addressText = address
        if (!address2.isEmpty) {
            addressText += ", " + address2
        }
        addressText += ", " + city
        addressText += ", " + state
        addressText += " " + zip
        mAddressLabel?.text = addressText
    }
    
    func initLabels() {
        mDealerNameLabel = UILabel()
        mDealerNameLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mDealerNameLabel!)
        
        //let titleLabelLeadingConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let titleLabelTopConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        let titleLabelCenterConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        guard let dealerNameFontName = mDealerNameLabel?.font?.fontName else {
            return
        }
        mDealerNameLabel?.font = UIFont(name: dealerNameFontName, size: 14)
        
        self.contentView.addConstraints([titleLabelTopConstraint, titleLabelCenterConstraint])
        
        mAddressLabel = UILabel()
        mAddressLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mAddressLabel!)
        
        //let addressLabelLeadingConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let addressLabelTopConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .top, relatedBy: .equal, toItem: mDealerNameLabel, attribute: .bottom, multiplier: 1, constant: 8)
        let addressLabelCenterConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        guard let addressFontName = mAddressLabel?.font?.fontName else {
            return
        }
        mAddressLabel?.font = UIFont(name: addressFontName, size: 12)
        
        self.contentView.addConstraints([addressLabelTopConstraint, addressLabelCenterConstraint])
        
        mPhoneLabel = UILabel()
        mPhoneLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mPhoneLabel!)
        
        //let addressLabelLeadingConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let phoneLabelTopConstraint = NSLayoutConstraint(item: mPhoneLabel!, attribute: .top, relatedBy: .equal, toItem: mAddressLabel, attribute: .bottom, multiplier: 1, constant: 8)
        let phoneLabelCenterConstraint = NSLayoutConstraint(item: mPhoneLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        guard let phoneFontName = mPhoneLabel?.font?.fontName else {
            return
        }
        mPhoneLabel?.font = UIFont(name: phoneFontName, size: 12)
        
        self.contentView.addConstraints([phoneLabelTopConstraint, phoneLabelCenterConstraint])
        
    }
    
    func initImageViews() {

            mPhoneImageView = UIImageView()
            mPhoneImageView?.translatesAutoresizingMaskIntoConstraints = false
            self.contentView.addSubview(mPhoneImageView!)
            mPhoneImageView?.image = UIImage(named: "call")
            let phoneImageGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onPhoneImageClicked))
            mPhoneImageView?.addGestureRecognizer(phoneImageGestureRecognizer)
            mPhoneImageView?.isUserInteractionEnabled = true

            mDirectionsImageView = UIImageView()
            mDirectionsImageView?.translatesAutoresizingMaskIntoConstraints = false
            self.contentView.addSubview(mDirectionsImageView!)
            mDirectionsImageView?.image = UIImage(named: "directions")
            let directionsImageGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onDirectionsImageClicked))
            mDirectionsImageView?.addGestureRecognizer(directionsImageGestureRecognizer)
            mDirectionsImageView?.isUserInteractionEnabled = true
            mImageViewArray?.append(mDirectionsImageView!)

            mWebsiteImageView = UIImageView()
            mWebsiteImageView?.translatesAutoresizingMaskIntoConstraints = false
            self.contentView.addSubview(mWebsiteImageView!)
            mWebsiteImageView?.image = UIImage(named: "website")
            let websiteImageGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onWebsiteImageClicked))
            mWebsiteImageView?.addGestureRecognizer(websiteImageGestureRecognizer)
            mWebsiteImageView?.isUserInteractionEnabled = true
            mImageViewArray?.append(mWebsiteImageView!)
        
            mFacebookImageView = UIImageView()
            mFacebookImageView?.translatesAutoresizingMaskIntoConstraints = false
            self.contentView.addSubview(mFacebookImageView!)
            mFacebookImageView?.image = UIImage(named: "facebook")
            let facebookImageGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onFacebookImageClicked))
            mFacebookImageView?.addGestureRecognizer(facebookImageGestureRecognizer)
            mFacebookImageView?.isUserInteractionEnabled = true
            mImageViewArray?.append(mFacebookImageView!)
        
    }
    
    func initImageViewArray() {
        mImageViewArray = [UIImageView]()
        
        if let phone = mDealer?.mPhone, !phone.isEmpty {
            mImageViewArray?.append(mPhoneImageView!)
            mPhoneImageView?.image = UIImage(named: "call")
        } else {
            mPhoneImageView?.image = nil
        }
        
        if let latitude = mDealer?.mLatitude, let longitude = mDealer?.mLongitude, !latitude.isEmpty, !longitude.isEmpty {
            mImageViewArray?.append(mDirectionsImageView!)
            mDirectionsImageView?.image = UIImage(named: "directions")
        } else {
            mDirectionsImageView?.image = nil
        }
        
        if let website = mDealer?.mWebsite, !website.isEmpty {
            mImageViewArray?.append(mWebsiteImageView!)
            mWebsiteImageView?.image = UIImage(named: "website")
        } else {
            mWebsiteImageView?.image = nil
        }
        
        if let facebook = mDealer?.mFacebook, !facebook.isEmpty {
            mImageViewArray?.append(mFacebookImageView!)
            mFacebookImageView?.image = UIImage(named: "facebook")
        } else {
            mFacebookImageView?.image = nil
        }
    }
    
    func initImageViewConstraints() {
    
        if let constraints = mConstraints {
            self.contentView.removeConstraints(constraints)
        }
        
        if (mImageViewArray?.count == 0) {
            return
        } else if (mImageViewArray?.count == 1) {
            
            let firstImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let firstImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
            self.contentView.addConstraints([firstImageTopConstraint, firstImageTrailingConstraint])
            mConstraints?.append(firstImageTopConstraint)
            mConstraints?.append(firstImageTrailingConstraint)
            
        } else if (mImageViewArray?.count == 2) {
            
            let firstImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let firstImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .trailing, relatedBy: .equal, toItem: mImageViewArray?[1], attribute: .leading, multiplier: 1, constant: -4)
            self.contentView.addConstraints([firstImageTopConstraint, firstImageTrailingConstraint])
            mConstraints?.append(firstImageTopConstraint)
            mConstraints?.append(firstImageTrailingConstraint)
            
            let secondImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let secondImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 4)
            self.contentView.addConstraints([secondImageTopConstraint, secondImageTrailingConstraint])
            mConstraints?.append(secondImageTopConstraint)
            mConstraints?.append(secondImageTrailingConstraint)
            
        } else if (mImageViewArray?.count == 3) {
            
            let firstImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let firstImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .trailing, relatedBy: .equal, toItem: mImageViewArray?[1], attribute: .leading, multiplier: 1, constant: -4)
            self.contentView.addConstraints([firstImageTopConstraint, firstImageTrailingConstraint])
            mConstraints?.append(firstImageTopConstraint)
            mConstraints?.append(firstImageTrailingConstraint)
            
            let secondImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let secondImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
            self.contentView.addConstraints([secondImageTopConstraint, secondImageTrailingConstraint])
            mConstraints?.append(secondImageTopConstraint)
            mConstraints?.append(secondImageTrailingConstraint)
            
            let thirdImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[2], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let thirdImageLeadingConstraint = NSLayoutConstraint(item: mImageViewArray?[2], attribute: .leading, relatedBy: .equal, toItem: mImageViewArray?[1], attribute: .trailing, multiplier: 1, constant: 8)
            self.contentView.addConstraints([thirdImageTopConstraint, thirdImageLeadingConstraint])
            mConstraints?.append(thirdImageTopConstraint)
            mConstraints?.append(thirdImageLeadingConstraint)
            
        } else if (mImageViewArray?.count == 4) {
            
            let firstImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let firstImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[0], attribute: .trailing, relatedBy: .equal, toItem: mImageViewArray?[1], attribute: .leading, multiplier: 1, constant: -4)
            self.contentView.addConstraints([firstImageTopConstraint, firstImageTrailingConstraint])
            mConstraints?.append(firstImageTopConstraint)
            mConstraints?.append(firstImageTrailingConstraint)
            
            let secondImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let secondImageTrailingConstraint = NSLayoutConstraint(item: mImageViewArray?[1], attribute: .trailing, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: -4)
            self.contentView.addConstraints([secondImageTopConstraint, secondImageTrailingConstraint])
            mConstraints?.append(secondImageTopConstraint)
            mConstraints?.append(secondImageTrailingConstraint)
            
            let thirdImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[2], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let thirdImageLeadingConstraint = NSLayoutConstraint(item: mImageViewArray?[2], attribute: .leading, relatedBy: .equal, toItem: mImageViewArray?[1], attribute: .trailing, multiplier: 1, constant: 8)
            self.contentView.addConstraints([thirdImageTopConstraint, thirdImageLeadingConstraint])
            mConstraints?.append(thirdImageTopConstraint)
            mConstraints?.append(thirdImageLeadingConstraint)
            
            let fourthImageTopConstraint = NSLayoutConstraint(item: mImageViewArray?[3], attribute: .top, relatedBy: .equal, toItem: mPhoneLabel, attribute: .bottom, multiplier: 1, constant: 8)
            let fourthImageLeadingConstraint = NSLayoutConstraint(item: mImageViewArray?[3], attribute: .leading, relatedBy: .equal, toItem: mImageViewArray?[2], attribute: .trailing, multiplier: 1, constant: 8)
            self.contentView.addConstraints([fourthImageTopConstraint, fourthImageLeadingConstraint])
            mConstraints?.append(fourthImageTopConstraint)
            mConstraints?.append(fourthImageLeadingConstraint)
        }
    }
    
    func initCellHeight() {
        
        if (mImageViewArray?.count == 0) {
            let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mPhoneLabel!, attribute: .bottom, multiplier: 1, constant: 8)
            self.contentView.addConstraint(cellBottomEdgeConstraint)
        } else {
            let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mImageViewArray?[0], attribute: .bottom, multiplier: 1, constant: 8)
            self.contentView.addConstraint(cellBottomEdgeConstraint)
        }
    }
    
    func initBackgroundColor(isSelected: Bool) {
        if(isSelected) {
            self.contentView.backgroundColor = UIColor.lightGray
        } else {
            self.contentView.backgroundColor = UIColor.clear
        }
    }
    
    @objc func onFacebookImageClicked(sender: UITapGestureRecognizer) {
        
        guard let facebook = mDealer?.mFacebook else {
            return
        }
        
        if let url = URL(string: facebook) {
            UIApplication.shared.open(url, options: [:])
        }
        
    }
    
    @objc func onDirectionsImageClicked(sender: UITapGestureRecognizer) {
        
        guard let latitude = mDealer?.mLatitude, let longitude = mDealer?.mLongitude, let name = mDealer?.mBusinessName else {
            return
        }
        guard let latitudeDouble = Double(latitude), let longitudeDouble = Double(longitude) else {
            return
        }
        
        let coordinate = CLLocationCoordinate2DMake(latitudeDouble,longitudeDouble)
        let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: coordinate, addressDictionary:nil))
        mapItem.name = name
        mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey : MKLaunchOptionsDirectionsModeDriving])
        
    }
    
    @objc func onPhoneImageClicked(sender: UITapGestureRecognizer) {
        
        guard let dealerPhoneFormattedForUrl = formatPhoneNumber(number: mDealer?.mPhone) else {
            return
        }
        //let phone = "949-510-5263"
        if let url = URL(string: "tel://\(dealerPhoneFormattedForUrl)"), UIApplication.shared.canOpenURL(url) {
            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
        
    }
    
    @objc func onWebsiteImageClicked(sender: UITapGestureRecognizer) {
        guard let website = mDealer?.mWebsite else {
            return
        }
        
        if let url = URL(string: website) {
            UIApplication.shared.open(url, options: [:])
        }
    }
    
    func formatPhoneNumber(number: String?) -> String? {
        guard var phoneNumber = number else {
            return nil
        }
        //text2 = text2.replacingOccurrences(of: "\\", with: "", options: NSString.CompareOptions.literal, range: nil)
        phoneNumber = phoneNumber.replacingOccurrences(of: "(", with: "")
        phoneNumber = phoneNumber.replacingOccurrences(of: ")", with: "")
        phoneNumber = phoneNumber.replacingOccurrences(of: " ", with: "")
        phoneNumber = phoneNumber.replacingOccurrences(of: "-", with: "")
        
        return phoneNumber
    }
    
}
