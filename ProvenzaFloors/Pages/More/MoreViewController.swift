//
//  MoreViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/24/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation
import UIKit

class MoreViewController : BaseViewController {
    
    
    @IBOutlet weak var mScrollView: UIScrollView!
    @IBOutlet weak var mContentView: UIView!
    
    var mLogo : UIImageView?
    var mHeadquartersTitle : UILabel?
    var mHeadquartersText : UILabel?
    var mContactTitle : UILabel?
    var mContactText : UILabel?
    var mPrivacyTitle : UILabel?
    var mPrivacyText : UILabel?
    var mTermsTitle : UILabel?
    var mTermsText : UILabel?
    var mFacebook : UIImageView?
    var mOnline : UIImageView?
    
    
    override func viewDidLoad() {
        initLogo()
        initText()
        initFacebookAndOnlineIcons()
        initContentViewHeight()
    }
    
    override func isInsideNavigationController() -> Bool? {
        return true
    }
    
    override func getNavigationController() -> UINavigationController? {
        return self.navigationController
    }
    
    func initLogo() {
        mLogo = UIImageView()
        mLogo?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mLogo!)
        mLogo?.image = UIImage(named: "provenza-company-logo_142x48")
        
        let logoTopConstraint = NSLayoutConstraint(item: mLogo!, attribute: .top, relatedBy: .equal, toItem: mContentView, attribute: .top, multiplier: 1, constant: 24)
        let logoLeadingConstraint = NSLayoutConstraint(item: mLogo!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        
        mContentView.addConstraints([logoTopConstraint, logoLeadingConstraint])
        
    }
    
    func initText() {
        mHeadquartersTitle = UILabel()
        mHeadquartersTitle?.translatesAutoresizingMaskIntoConstraints = false
        mHeadquartersTitle?.text = "Corporate Headquarters:"
        mHeadquartersTitle?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mHeadquartersTitle?.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        mContentView.addSubview(mHeadquartersTitle!)
        //mLabel?.lineBreakMode = .byWordWrapping
        //mLabel?.numberOfLines = 0
        
        let headquartersTitleTopConstraint = NSLayoutConstraint(item: mHeadquartersTitle!, attribute: .top, relatedBy: .equal, toItem: mLogo!, attribute: .bottom, multiplier: 1, constant: 12)
        let headquartersTitleLeadingConstraint = NSLayoutConstraint(item: mHeadquartersTitle!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let headquartersTitleTrailingConstraint = NSLayoutConstraint(item: mHeadquartersTitle!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([headquartersTitleLeadingConstraint, headquartersTitleTopConstraint, headquartersTitleTrailingConstraint])
        
        mHeadquartersText = UILabel()
        mHeadquartersText?.translatesAutoresizingMaskIntoConstraints = false
        mHeadquartersText?.text = "15541 Mosher Avenue, Tustin, California 92780 United States\n\nNot Open to the Public \u{2014} Please use our \"Retailer Locator\" to find an authorized Provenza retailer near you."
        mHeadquartersText?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mHeadquartersText?.font = UIFont.systemFont(ofSize: 11, weight: .light)
        
        mHeadquartersText?.lineBreakMode = .byWordWrapping
        mHeadquartersText?.numberOfLines = 0
        
        mContentView.addSubview(mHeadquartersText!)
        
        let headquartersTextTopConstraint = NSLayoutConstraint(item: mHeadquartersText!, attribute: .top, relatedBy: .equal, toItem: mHeadquartersTitle!, attribute: .bottom, multiplier: 1, constant: 2)
        let headquartersTextLeadingConstraint = NSLayoutConstraint(item: mHeadquartersText!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let headquartersTextTrailingConstraint = NSLayoutConstraint(item: mHeadquartersText!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([headquartersTextTopConstraint, headquartersTextLeadingConstraint, headquartersTextTrailingConstraint])
        
        //-------------------
        
        mContactTitle = UILabel()
        mContactTitle?.translatesAutoresizingMaskIntoConstraints = false
        mContactTitle?.text = "Contact Information:"
        mContactTitle?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mContactTitle?.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        mContentView.addSubview(mContactTitle!)
        //mLabel?.lineBreakMode = .byWordWrapping
        //mLabel?.numberOfLines = 0
        
        let contactTitleTopConstraint = NSLayoutConstraint(item: mContactTitle!, attribute: .top, relatedBy: .equal, toItem: mHeadquartersText!, attribute: .bottom, multiplier: 1, constant: 12)
        let contactTitleLeadingConstraint = NSLayoutConstraint(item: mContactTitle!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let contactTitleTrailingConstraint = NSLayoutConstraint(item: mContactTitle!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([contactTitleTopConstraint, contactTitleLeadingConstraint, contactTitleTrailingConstraint])
        
        mContactText = UILabel()
        mContactText?.translatesAutoresizingMaskIntoConstraints = false
        mContactText?.text = "Toll Free: +1 (877) 455-7890\nDirect: +1 (949) 788-0900\nFax: +1 (949) 788-0515\nEmail: support@provenzafloors.com"
        mContactText?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mContactText?.font = UIFont.systemFont(ofSize: 11, weight: .light)
        
        mContactText?.lineBreakMode = .byWordWrapping
        mContactText?.numberOfLines = 0
        
        mContentView.addSubview(mContactText!)
        
        let contactTextTopConstraint = NSLayoutConstraint(item: mContactText!, attribute: .top, relatedBy: .equal, toItem: mContactTitle!, attribute: .bottom, multiplier: 1, constant: 2)
        let contactTextLeadingConstraint = NSLayoutConstraint(item: mContactText!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let contactTextTrailingConstraint = NSLayoutConstraint(item: mContactText!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([contactTextTopConstraint, contactTextLeadingConstraint, contactTextTrailingConstraint])
        
        //-----------------
        
        mPrivacyTitle = UILabel()
        mPrivacyTitle?.translatesAutoresizingMaskIntoConstraints = false
        mPrivacyTitle?.text = "Your Privacy:"
        mPrivacyTitle?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mPrivacyTitle?.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        mContentView.addSubview(mPrivacyTitle!)
        //mLabel?.lineBreakMode = .byWordWrapping
        //mLabel?.numberOfLines = 0
        
        let privacyTitleTopConstraint = NSLayoutConstraint(item: mPrivacyTitle!, attribute: .top, relatedBy: .equal, toItem: mContactText!, attribute: .bottom, multiplier: 1, constant: 12)
        let privacyTitleLeadingConstraint = NSLayoutConstraint(item: mPrivacyTitle!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let privacyTitleTrailingConstraint = NSLayoutConstraint(item: mPrivacyTitle!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([privacyTitleTopConstraint, privacyTitleLeadingConstraint, privacyTitleTrailingConstraint])
        
        mPrivacyText = UILabel()
        mPrivacyText?.translatesAutoresizingMaskIntoConstraints = false
        mPrivacyText?.text = "In using this APP, we may ask for permission to use your current location to find a retailer nearby, and/or request permission to access your device to \"share\" a product photo to it. We do not collect and/or store any data from your device. We do not use \"cookies.\" We value your privacy."
        mPrivacyText?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mPrivacyText?.font = UIFont.systemFont(ofSize: 11, weight: .light)
        
        mPrivacyText?.lineBreakMode = .byWordWrapping
        mPrivacyText?.numberOfLines = 0
        
        mContentView.addSubview(mPrivacyText!)
        
        let privacyTextTopConstraint = NSLayoutConstraint(item: mPrivacyText!, attribute: .top, relatedBy: .equal, toItem: mPrivacyTitle!, attribute: .bottom, multiplier: 1, constant: 2)
        let privacyTextLeadingConstraint = NSLayoutConstraint(item: mPrivacyText!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let privacyTextTrailingConstraint = NSLayoutConstraint(item: mPrivacyText!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([privacyTextTopConstraint, privacyTextLeadingConstraint, privacyTextTrailingConstraint])
        
        //--------------------
        
        mTermsTitle = UILabel()
        mTermsTitle?.translatesAutoresizingMaskIntoConstraints = false
        mTermsTitle?.text = "Terms of Use:"
        mTermsTitle?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mTermsTitle?.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        mContentView.addSubview(mTermsTitle!)
        //mLabel?.lineBreakMode = .byWordWrapping
        //mLabel?.numberOfLines = 0
        
        let termsTitleTopConstraint = NSLayoutConstraint(item: mTermsTitle!, attribute: .top, relatedBy: .equal, toItem: mPrivacyText!, attribute: .bottom, multiplier: 1, constant: 12)
        let termsTitleLeadingConstraint = NSLayoutConstraint(item: mTermsTitle!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let termsTitleTrailingConstraint = NSLayoutConstraint(item: mTermsTitle!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([termsTitleTopConstraint, termsTitleLeadingConstraint, termsTitleTrailingConstraint])
        
        mTermsText = UILabel()
        mTermsText?.translatesAutoresizingMaskIntoConstraints = false
        mTermsText?.text = "Product images, including but not limited to, floor samples and room scene photos shown here may vary in color, detail, and/or appearance to the actual products they represent due to variations in lighting, product samples, and/or variation in graphics settings among viewing devices. No warranty is made on product photography displayed here.\n\nProducts and product information shown here is subject to change without notice or obligation.\n\nOnce you have narrowed your product search using this app, please use our \"Retailer Locator\" to find an authorized Provenza retailer nearby to see the actual showroom sample before making your final selection and purchase.\n\n\u{00A9}2019 Provenza Floors, Inc. All Rights Reserved."
        mTermsText?.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        mTermsText?.font = UIFont.systemFont(ofSize: 11, weight: .light)
        
        mTermsText?.lineBreakMode = .byWordWrapping
        mTermsText?.numberOfLines = 0
        
        mContentView.addSubview(mTermsText!)
        
        let termsTextTopConstraint = NSLayoutConstraint(item: mTermsText!, attribute: .top, relatedBy: .equal, toItem: mTermsTitle!, attribute: .bottom, multiplier: 1, constant: 2)
        let termsTextLeadingConstraint = NSLayoutConstraint(item: mTermsText!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        let termsTextTrailingConstraint = NSLayoutConstraint(item: mTermsText!, attribute: .trailing, relatedBy: .equal, toItem: mContentView, attribute: .trailing, multiplier: 1, constant: -14)
        
        mContentView.addConstraints([termsTextTopConstraint, termsTextLeadingConstraint, termsTextTrailingConstraint])
        
    }
    
    func initFacebookAndOnlineIcons() {
        
        mFacebook = UIImageView()
        mFacebook?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mFacebook!)
        mFacebook?.image = UIImage(named: "findusonfacebook_99x23")
        
        mFacebook?.isUserInteractionEnabled = true
        let facebookTapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onFacebookTapped))
        mFacebook?.addGestureRecognizer(facebookTapGestureRecognizer)
        
        let facebookTopConstraint = NSLayoutConstraint(item: mFacebook!, attribute: .top, relatedBy: .equal, toItem: mTermsText!, attribute: .bottom, multiplier: 1, constant: 24)
        let facebookLeadingConstraint = NSLayoutConstraint(item: mFacebook!, attribute: .leading, relatedBy: .equal, toItem: mContentView, attribute: .leading, multiplier: 1, constant: 14)
        
        mContentView.addConstraints([facebookTopConstraint, facebookLeadingConstraint])
        
        //-----------
        
        mOnline = UIImageView()
        mOnline?.translatesAutoresizingMaskIntoConstraints = false
        mContentView.addSubview(mOnline!)
        mOnline?.image = UIImage(named: "seeusonline_124x23")
        
        mOnline?.isUserInteractionEnabled = true
        let onlineTapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.onOnlineTapped))
        mOnline?.addGestureRecognizer(onlineTapGestureRecognizer)
        
        let onlineTopConstraint = NSLayoutConstraint(item: mOnline!, attribute: .top, relatedBy: .equal, toItem: mTermsText!, attribute: .bottom, multiplier: 1, constant: 24)
        let onlineLeadingConstraint = NSLayoutConstraint(item: mOnline!, attribute: .leading, relatedBy: .equal, toItem: mFacebook!, attribute: .trailing, multiplier: 1, constant: 14)
        
        mContentView.addConstraints([onlineTopConstraint, onlineLeadingConstraint])
        
    }
    
    func initContentViewHeight() {
        let contentViewBottomConstraint = NSLayoutConstraint(item: mContentView, attribute: .bottom, relatedBy: .equal, toItem: mOnline!, attribute: .bottom, multiplier: 1, constant: 24)
        mScrollView.addConstraint(contentViewBottomConstraint)
    }
    
    @objc func onFacebookTapped(sender: UITapGestureRecognizer) {
        
        let facebook = "https://www.facebook.com/ProvenzaFloorsUSA"
        
        if let url = URL(string: facebook) {
            UIApplication.shared.open(url, options: [:])
        }
    }
    
    @objc func onOnlineTapped(sender: UITapGestureRecognizer) {
        
        let website = "https://provenzafloors.com"
        
        if let url = URL(string: website) {
            UIApplication.shared.open(url, options: [:])
        }
        
    }
    
}
