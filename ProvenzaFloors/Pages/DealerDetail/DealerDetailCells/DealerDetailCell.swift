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
    var mDealerNameLabel: UILabel?
    
    func bindCellModel(dealer: Dealer?) {
        mDealer = dealer
        mDealerNameLabel?.text = dealer?.mBusinessName
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        initView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func initView() {
        mDealerNameLabel = UILabel()
        mDealerNameLabel?.translatesAutoresizingMaskIntoConstraints = false
        
        self.contentView.addSubview(mDealerNameLabel!)
        
        let titleLabelLeadingConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .leading, relatedBy: .equal, toItem: self.contentView, attribute: .leading, multiplier: 1, constant: 8)
        let titleLabelTopConstraint = NSLayoutConstraint(item: mDealerNameLabel!, attribute: .top, relatedBy: .equal, toItem: self.contentView, attribute: .top, multiplier: 1, constant: 8)
        
        self.contentView.addConstraints([titleLabelLeadingConstraint, titleLabelTopConstraint])
    }
    
}
