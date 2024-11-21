//
//  DealerDetailViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/29/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class DealerDetailViewController : BaseViewController, DealerDetailView, UITableViewDelegate, UITableViewDataSource {

    var mSelectedDealer: Dealer?
    var mFoundDealers: [Dealer]?
    
    @IBOutlet weak var mDealerDetailView: UITableView!
    
    override func viewDidLoad() {
        self.title = "Retailers"
        mDealerDetailView.register(DealerDetailCell.self, forCellReuseIdentifier: "DealerDetailCell")
        mDealerDetailView.delegate = self
        mDealerDetailView.dataSource = self
    }
    
    //mHomePageView?.separatorStyle = .none
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let dealers = mFoundDealers else {
            return 0
        }
        
        if(dealers.count == 1) {
            mDealerDetailView.separatorStyle = .none
        }
        
        return dealers.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let dealerDetailCell = tableView.dequeueReusableCell(withIdentifier: "DealerDetailCell", for: indexPath) as? DealerDetailCell else {
            return UITableViewCell()
        }
        
        guard let dealers = mFoundDealers else {
            return UITableViewCell()
        }
        
        if (dealers[indexPath.row].mID == mSelectedDealer?.mID) {
            if (dealers.count == 1) {
                dealerDetailCell.bindCellModel(dealer: dealers[indexPath.row], isSelected: true, isOnlySelected: true)
            } else {
                dealerDetailCell.bindCellModel(dealer: dealers[indexPath.row], isSelected: true, isOnlySelected: false)
            }
        } else {
            dealerDetailCell.bindCellModel(dealer: dealers[indexPath.row], isSelected: false, isOnlySelected: false)
        }
        
        dealerDetailCell.preservesSuperviewLayoutMargins = false
        dealerDetailCell.separatorInset = UIEdgeInsets.zero
        dealerDetailCell.layoutMargins = UIEdgeInsets.zero
        
        return dealerDetailCell
    }
    
    
}
