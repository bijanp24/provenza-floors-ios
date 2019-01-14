//
//  DealerDetailCell.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/6/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class DealerDetailCell : UITableViewCell {
    
    var mDealer: Dealer?
    var mIsSelected: Bool?
    var mDealerNameLabel: UILabel?
    var mAddressLabel: UILabel?
    var mPhoneLabel: UILabel?
    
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
        mAddressLabel?.text = dealer?.mAddress
        mPhoneLabel?.text = dealer?.mPhone
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.selectionStyle = .none
        initView()
        initCellHeight()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func initView() {
        mDealerNameLabel = UILabel()
        mDealerNameLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mDealerNameLabel!)
        
        //let titleLabelLeadingConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let titleLabelTopConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        let titleLabelCenterConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        self.contentView.addConstraints([titleLabelTopConstraint, titleLabelCenterConstraint])
        
        mAddressLabel = UILabel()
        mAddressLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mAddressLabel!)
        
        //let addressLabelLeadingConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let addressLabelTopConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .top, relatedBy: .equal, toItem: mDealerNameLabel, attribute: .bottom, multiplier: 1, constant: 8)
        let addressLabelCenterConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        self.contentView.addConstraints([addressLabelTopConstraint, addressLabelCenterConstraint])
        
        mPhoneLabel = UILabel()
        mPhoneLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mPhoneLabel!)
        
        //let addressLabelLeadingConstraint = NSLayoutConstraint(item: mAddressLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let phoneLabelTopConstraint = NSLayoutConstraint(item: mPhoneLabel!, attribute: .top, relatedBy: .equal, toItem: mAddressLabel, attribute: .bottom, multiplier: 1, constant: 8)
        let phoneLabelCenterConstraint = NSLayoutConstraint(item: mPhoneLabel!, attribute: .centerX, relatedBy: .equal, toItem: self.contentView, attribute: .centerX, multiplier: 1, constant: 0)
        
        self.contentView.addConstraints([phoneLabelTopConstraint, phoneLabelCenterConstraint])
        
        
 
    }
    
    func initCellHeight() {
        
        let cellBottomEdgeConstraint = NSLayoutConstraint(item: self.contentView, attribute: .bottom, relatedBy: .equal, toItem: mPhoneLabel!, attribute: .bottom, multiplier: 1, constant: 8)
        self.contentView.addConstraint(cellBottomEdgeConstraint)
    }
    
    func initBackgroundColor(isSelected: Bool) {
        
        if(isSelected) {
            self.contentView.backgroundColor = UIColor.lightGray
        } else {
            self.contentView.backgroundColor = UIColor.clear
        }
        
    }
    
}
