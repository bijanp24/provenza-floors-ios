//
//  HomepageViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/25/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import ImageSlideshow

class HomepageViewController : BaseViewController, HomepageView, UITableViewDelegate, UITableViewDataSource {
    
    var mPresenter: HomepageActions?
    
    @IBOutlet weak var mHomePageView: UITableView!
    
    override func viewDidLoad() {
        initHomePage()
        let logo = UIImage(named: "provenza-company-logo_142x48")
        let imageView = UIImageView(image:logo)
        self.navigationItem.titleView = imageView
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
    }
 
    override func didRotate(from fromInterfaceOrientation: UIInterfaceOrientation) {
        //var rows = [IndexPath]()
        //rows.append(IndexPath(row: 0, section: 0))
        //rows.append(IndexPath(row: 1, section: 0))
        //mHomePageView?.reloadRows(at: rows, with: .none)
        //mHomePageView?.reloadData()
    }
    
    override func willAnimateRotation(to toInterfaceOrientation: UIInterfaceOrientation, duration: TimeInterval) {
        let sliderCell = mHomePageView?.cellForRow(at: IndexPath(row: 0, section: 0)) as? SliderHomePageCell
        sliderCell?.updateSliderHeightConstraint()
        mHomePageView?.reloadData()
    }
    
    func initHomePage() {
        mHomePageView?.separatorStyle = .none
        mHomePageView.delegate = self
        mHomePageView.dataSource = self
        mHomePageView?.allowsSelection = false
        HomePageViewManager.getInstance()?.registerHomePageCells(homePageView: mHomePageView)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let homePageCellModels = HomepageManager.getInstance()?.mHomepage?.mHomePageCellModels {
            return homePageCellModels.count
        }
        
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let row = indexPath.row
        Logger.log("Current Row: \(row)")
        guard let homePageCellModels = HomepageManager.getInstance()?.mHomepage?.mHomePageCellModels, let cellModelType = homePageCellModels[indexPath.row].getCellType() else {
            return UITableViewCell()
        }
        
        guard let homePageCell = tableView.dequeueReusableCell(withIdentifier: cellModelType, for: indexPath) as? HomePageCell else {
            return UITableViewCell()
        }
        
        homePageCell.bindCellModel(cellModel: homePageCellModels[indexPath.row])
        return homePageCell
    }
    
    override func isInsideNavigationController() -> Bool? {
        return true
    }
    
    override func getNavigationController() -> UINavigationController? {
        return self.navigationController
    }
    
    /*override func viewDidLoad() {
        initPresenter()
        initSlider()
        
        if let dealers = DealerManager.getInstance()?.mDealers {
            Logger.log("Dealer manager has \(dealers.count) dealers loaded")
        }
    }
    
    func initPresenter() {
        mPresenter = HomepagePresenter(view: self)
    }
    
    func initSlider() {
        mSlider.slideshowInterval = 5.0
        mPresenter?.loadHomepage()
    }
    
    func onSliderImagesLoaded(images: [InputSource]?) {
        guard let sliderImages = images else {
            Logger.log("Unable to unwrap slider image sources")
            return
        }
        
        mSlider.setImageInputs(sliderImages)
    }*/
    
}
