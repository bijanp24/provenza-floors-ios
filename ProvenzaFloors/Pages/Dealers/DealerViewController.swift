//
//  DealerViewController.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import UIKit
import GoogleMaps

class DealerViewController : BaseViewController, DealerView, UITextFieldDelegate, UITableViewDelegate, UITableViewDataSource, GMSMapViewDelegate, SearchTypePickerDelegate {
    
    @IBOutlet weak var viewAllResultsButton: UIButton!
    @IBOutlet weak var mSearchTypeTextField: PickerTextField!
    
    
    
    var mMap: GMSMapView?
    var mDealerMarkers: [GMSMarker] = [GMSMarker]()
    var mPresenter: DealerActions?
    
    var mRadiusImpl: SearchRadiusPickerImpl = SearchRadiusPickerImpl()
    var mTypeImpl: SearchTypePickerImpl = SearchTypePickerImpl()
    
    var mSuggestionView: UITableView?
    var mSuggestions: [AnySuggestion]?
    var mSuggestionViewBottomEdgeConstraint: NSLayoutConstraint?
    var mIsManuallyChangingSearchText: Bool?
    var mFoundDealers: [Dealer]?
    
    var mIsReadyForAutoCurrentLocationSearch: Bool?
    
    var mSelectedDealer: Dealer?
    
    let SUGGESTION_CELL_HEIGHT = 44
    let SUGGESTION_ROW_MAX = 6
    
    var mSearchTypePicker: UIPickerView?
    
    var mCurrentSearchTypeOption: SearchTypeOption?
    
    @IBOutlet weak var mSearchTextField: UITextField!

    override func viewDidLoad() {
        
        //mSearchTextField.textColor = mSearchTextField.textColor
        
        self.title = mLaunchExtras?["title"] as? String
        viewAllResultsButton.isHidden = true
        
        
        
        mCurrentSearchTypeOption = SearchTypeOption(title: "Current Location", type: SearchType.CurrentLocation)
        updateSearchTextFieldPlaceholder(searchType: SearchType.CurrentLocation)
        
        initPresenter()
        initMap()
        initView()
    }
    
    func initPresenter() {
        mPresenter = DealerPresenter(view: self, dealerFetcher: DealerManager.getInstance(), suggestionFetcher: DealerManager.getInstance())
        mPresenter?.startLocationService()
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        searchForDealers()
        return false
    }
    
    func searchForDealers() {
        guard let selectedSearchTypeIndex = mSearchTypePicker?.selectedRow(inComponent: 0) else {
            return
        }
        
        guard let searchTypeOption = mTypeImpl.getValueForIndex(index: selectedSearchTypeIndex), let searchType = searchTypeOption.mType else {
            return
        }
        
        let searchRadius = "10"
        
        mPresenter?.search(query: mSearchTextField.text, radius: searchRadius, type: searchType)
        closeKeyboard()
    }
    
    func closeKeyboard() {
        mSearchTextField.resignFirstResponder()
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        //let selectedSearchTypeIndex = mSearchTypePicker.selectedRow(inComponent: 0)
        //let searchType = mTypeImpl.getValueForIndex(index: selectedSearchTypeIndex)
        //let searchType = SearchType.CurrentLocation
        guard let selectedSearchTypeIndex = mSearchTypePicker?.selectedRow(inComponent: 0) else {
            return true
        }
        
        guard let searchTypeOption = mTypeImpl.getValueForIndex(index: selectedSearchTypeIndex), let searchType = searchTypeOption.mType else {
            return true
        }
        
        
        guard let searchQueryBeforeEdit = mSearchTextField.text, let updatedTextRange = Range(range, in: searchQueryBeforeEdit) else {
            Logger.log("Search query is nil cannot process auto suggest")
            return false
        }
        
        let updatedSearchQuery = searchQueryBeforeEdit.replacingCharacters(in: updatedTextRange, with: string)
        if let isManualSearchChange = mIsManuallyChangingSearchText, isManualSearchChange == true {
            mIsManuallyChangingSearchText = false
            return true
        }
        
        mPresenter?.onSearchQueryUpdated(query: updatedSearchQuery, type: searchType)
        return true
    }
    
    func onDealersLoaded(dealers: [Dealer]?) {
        if let foundDealers = dealers {
            Logger.log("Found \(foundDealers.count) dealers from search")
            mFoundDealers = foundDealers
            loadDealerMapMarkers(dealers: foundDealers)
        }
        
        if let searchType = mCurrentSearchTypeOption?.mType, searchType != SearchType.RetailerName {
            viewAllResultsButton.isHidden = false
        } else {
            viewAllResultsButton.isHidden = true
        }

    }
    
    func loadDealerMapMarkers(dealers: [Dealer]) {
        mMap?.clear()
        mDealerMarkers.removeAll()
        for dealer in dealers {
            guard let dealerLatString = dealer.mLatitude, let dealerLongString = dealer.mLongitude, let dealerLat = Double(dealerLatString), let dealerLong = Double(dealerLongString) else {
                continue
            }
            guard let city = dealer.mCity, let zip = dealer.mZip else {
                return
            }
            
            let dealerMarker = GMSMarker()
            dealerMarker.userData = dealer
            dealerMarker.position = CLLocationCoordinate2D(latitude: dealerLat, longitude: dealerLong)
            dealerMarker.title = dealer.mBusinessName
            //dealerMarker.title
            dealerMarker.snippet = city + ", " + zip
            dealerMarker.map = self.mMap
            mDealerMarkers.append(dealerMarker)
        }
        centerMapToMarkers()
    }
    
    func loadSelectedDealerMapMarker(dealer: Dealer) {
        mMap?.clear()
        mDealerMarkers.removeAll()
        guard let dealerLatString = dealer.mLatitude, let dealerLongString = dealer.mLongitude, let dealerLat = Double(dealerLatString), let dealerLong = Double(dealerLongString) else {
            return
        }
        
        guard let city = dealer.mCity, let zip = dealer.mZip else {
            return
        }
        
        let dealerMarker = GMSMarker()
        dealerMarker.userData = dealer
        dealerMarker.position = CLLocationCoordinate2D(latitude: dealerLat, longitude: dealerLong)
        dealerMarker.title = dealer.mBusinessName
        dealerMarker.snippet = city + ", " + zip
        dealerMarker.map = self.mMap
        mDealerMarkers.append(dealerMarker)
        mMap?.animate(with: GMSCameraUpdate.setTarget(dealerMarker.position, zoom: 10))
    }
    
    func centerMapToMarkers() {
        guard let firstLocation = (mDealerMarkers.first)?.position else {
            return
        }
        
        var bounds = GMSCoordinateBounds(coordinate: firstLocation, coordinate: firstLocation)
        for dealerMarker in mDealerMarkers {
            bounds = bounds.includingCoordinate(dealerMarker.position)
        }
        
        let update = GMSCameraUpdate.fit(bounds, withPadding: CGFloat(15))
        mMap?.animate(with: update)
    }
    
    func onSuggestionsUpdated(suggestions: [AnySuggestion]?) {
        mSuggestions = suggestions
        mSuggestionView?.reloadData()
        var rowCount = 0
        if let suggestionArray = mSuggestions {
            rowCount = suggestionArray.count
        }
        setAutoSuggestViewHeight(rowCount: rowCount)
    }
    
    func setAutoSuggestViewHeight(rowCount: Int) {
        var numberOfSuggestions = rowCount
        if (numberOfSuggestions > SUGGESTION_ROW_MAX) {
            numberOfSuggestions = SUGGESTION_ROW_MAX
        }
        mSuggestionViewBottomEdgeConstraint?.constant = CGFloat((numberOfSuggestions * SUGGESTION_CELL_HEIGHT))
        self.mSuggestionView?.layoutIfNeeded()
    }
    
    func onNoDealersFound() {
        AlertUtil.showBasicAlert(parent: self, title: "No Dealers found", message: "Your search did not match any results")
    }
    
    func initMap() {
        //TODO change to Provenza HQ long, lat
        let camera = GMSCameraPosition.camera(withLatitude: 33.71763, longitude: -117.83606, zoom: 10)
        let googleMap = GMSMapView.map(withFrame: self.view.frame, camera: camera)
        
        //ADD Constraints
        let topConstraint = NSLayoutConstraint(item: googleMap, attribute: NSLayoutConstraint.Attribute.top, relatedBy: NSLayoutConstraint.Relation.equal, toItem: self.view, attribute: NSLayoutConstraint.Attribute.top, multiplier: 1, constant: 0)
        let leadingConstraint = NSLayoutConstraint(item: googleMap, attribute: NSLayoutConstraint.Attribute.leading, relatedBy: NSLayoutConstraint.Relation.equal, toItem: self.view, attribute: NSLayoutConstraint.Attribute.leading, multiplier: 1, constant: 0)
        let trailingConstraint = NSLayoutConstraint(item: googleMap, attribute: NSLayoutConstraint.Attribute.trailing, relatedBy: NSLayoutConstraint.Relation.equal, toItem: self.view, attribute: NSLayoutConstraint.Attribute.trailing, multiplier: 1, constant: 0)
        let bottomConstraint = NSLayoutConstraint(item: googleMap, attribute: NSLayoutConstraint.Attribute.bottom, relatedBy: NSLayoutConstraint.Relation.equal, toItem: self.view, attribute: NSLayoutConstraint.Attribute.bottom, multiplier: 1, constant: 0)
        
        mMap = googleMap
        mMap?.delegate = self
        mMap?.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(googleMap)
        self.view.addConstraints([topConstraint, leadingConstraint, trailingConstraint, bottomConstraint])
    }
    
    func initSearchTypeViews() {
        
        let searchTypePickerView = UIPickerView()
        mSearchTypePicker = searchTypePickerView
        mTypeImpl.searchTypePickerDelegate = self
        searchTypePickerView.delegate = mTypeImpl
        searchTypePickerView.dataSource = mTypeImpl
        searchTypePickerView.selectRow(4, inComponent: 0, animated: false)
        
        mSearchTypeTextField.inputView = searchTypePickerView
        
        initPickerToolbar()
    }
    
    func initPickers() {
        /*
        self.view.bringSubviewToFront(mSearchRadiusPicker)
        mSearchRadiusPicker.delegate = mRadiusImpl
        mSearchRadiusPicker.dataSource = mRadiusImpl
        self.view.bringSubviewToFront(mSearchRadiusLabel)
        
        self.view.bringSubviewToFront(mSearchTypePicker)
        mTypeImpl.searchTypePickerDelegate = self
        mSearchTypePicker.delegate = mTypeImpl
        mSearchTypePicker.dataSource = mTypeImpl
        
        self.view.bringSubviewToFront(mSearchTypeLabel)
        
        let initialSearchType = mTypeImpl.mSearchTypes[0].mType
        handleInitPickerStates(searchType: initialSearchType)
         */
        
    }
    
    func initSearchBar() {
        self.view.bringSubviewToFront(mSearchTextField)
        mSearchTextField.delegate = self
    }
    
    func initAutoSuggestView() {
        mSuggestionView = UITableView()
        mSuggestionView?.dataSource = self
        mSuggestionView?.delegate = self
        mSuggestionView?.translatesAutoresizingMaskIntoConstraints = false
        mSuggestionView?.register(UITableViewCell.self, forCellReuseIdentifier: "Suggestion")
        initAutoSuggestViewConstraints()
    }
    
    func initAutoSuggestViewConstraints() {
        guard let tableView = mSuggestionView else {
            return
        }
        
        let leadingEdgeConstraint = NSLayoutConstraint(item: tableView, attribute: NSLayoutConstraint.Attribute.leading, relatedBy: NSLayoutConstraint.Relation.equal, toItem: mSearchTextField, attribute: NSLayoutConstraint.Attribute.leading, multiplier: 1, constant: 0)
        let trailingEdgeConstraint = NSLayoutConstraint(item: tableView, attribute: NSLayoutConstraint.Attribute.trailing, relatedBy: NSLayoutConstraint.Relation.equal, toItem: mSearchTextField, attribute: NSLayoutConstraint.Attribute.trailing, multiplier: 1, constant: 0)
        let topEdgeConstraint = NSLayoutConstraint(item: tableView, attribute: NSLayoutConstraint.Attribute.top, relatedBy: NSLayoutConstraint.Relation.equal, toItem: mSearchTextField, attribute: NSLayoutConstraint.Attribute.bottom, multiplier: 1, constant: 0)
        let bottomEdgeConstraint = NSLayoutConstraint(item: tableView, attribute: NSLayoutConstraint.Attribute.bottom, relatedBy: NSLayoutConstraint.Relation.equal, toItem: mSearchTextField, attribute: NSLayoutConstraint.Attribute.bottom, multiplier: 1, constant: 0)
        
        mSuggestionViewBottomEdgeConstraint = bottomEdgeConstraint
        
        self.view.addSubview(tableView)
        self.view.addConstraints([leadingEdgeConstraint, trailingEdgeConstraint, topEdgeConstraint, bottomEdgeConstraint])
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let suggestions = mSuggestions {
            return suggestions.count
        }
        
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let suggestionCell = tableView.dequeueReusableCell(withIdentifier: "Suggestion", for: indexPath)
        
        if let suggestions = mSuggestions {
            suggestionCell.textLabel?.text = suggestions[indexPath.row].getSuggestionName()
        }
        
        return suggestionCell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let suggestions = mSuggestions {
            handleSuggestionClick(suggestion: suggestions[indexPath.row])
        }
    }
    
    /*
    func mapView(_ mapView: GMSMapView, markerInfoWindow marker: GMSMarker) -> UIView? {
        
        guard let dealer = marker.userData as? Dealer else {
            return nil
        }
        
        guard let city = dealer.mCity, let zip = dealer.mZip else {
            return nil
        }
        
        let view = UIView(frame: CGRect.init(x: 0, y: 0, width: 200, height: 70))
        view.backgroundColor = UIColor.white
        view.layer.cornerRadius = 6
        
        let dealerNameLabel = UILabel()
        dealerNameLabel.text = dealer.mBusinessName
        view.addSubview(dealerNameLabel)
        
        let dealerNameFont = UIFont(name: "SFUIText-Regular", size: 12)
        dealerNameLabel.font = dealerNameFont
        dealerNameLabel.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let dealerNameLeadingConstraint = NSLayoutConstraint(item: dealerNameLabel, attribute: .leading, relatedBy: .equal, toItem: view, attribute: .leading, multiplier: 1, constant: 4)
        let dealerNameTopConstraint = NSLayoutConstraint(item: dealerNameLabel, attribute: .top, relatedBy: .equal, toItem: view, attribute: .top, multiplier: 1, constant: 4)
        
        view.addConstraints([dealerNameLeadingConstraint, dealerNameTopConstraint])
        
        let cityZipLabel = UILabel()
        cityZipLabel.text = city + ", " + zip
        cityZipLabel.font = UIFont.systemFont(ofSize: 14, weight: .light)
        view.addSubview(cityZipLabel)
        
        let cityZipLabelFont = UIFont(name: "SFUIText-Light", size: 12)
        cityZipLabel.font = cityZipLabelFont
        cityZipLabel.textColor = UIColor(red: 80/255, green: 81/255, blue: 83/255, alpha: 1.0)
        
        let cityZipLeadingConstraint = NSLayoutConstraint(item: dealerNameLabel, attribute: .leading, relatedBy: .equal, toItem: view, attribute: .leading, multiplier: 1, constant: 4)
        let cityZipTopConstraint = NSLayoutConstraint(item: dealerNameLabel, attribute: .top, relatedBy: .equal, toItem: dealerNameLabel, attribute: .top, multiplier: 1, constant: 4)
        
        view.addConstraints([cityZipLeadingConstraint, cityZipTopConstraint])
 
        
        return view
    }
    */
    
    func mapView(_ mapView: GMSMapView, didTapInfoWindowOf marker: GMSMarker) {
        if let dealer = marker.userData as? Dealer {
            onDealerMarkerClicked(dealer: dealer)
        }
    }
    
    func onDealerMarkerClicked(dealer: Dealer) {
        mSelectedDealer = dealer
        self.performSegue(withIdentifier: "showDealerDetail", sender: self)
    }
    
    func handleSuggestionClick(suggestion: AnySuggestion) {
        guard let suggestionType = suggestion.getSuggestionType() else {
            return
        }
        
        switch(suggestionType) {
            case SuggestionType.Dealer:
                handleDealerSuggestionClicked(dealerSuggestion: suggestion as! SearchSuggestion<Dealer>)
                break
            
            case SuggestionType.State:
                handleStateSuggestionClicked(stateSuggestion: suggestion as! SearchSuggestion<State>)
                break
        }
    }
    
    func handleStateSuggestionClicked(stateSuggestion: SearchSuggestion<State>) {
        if let clickedState = stateSuggestion.mData, let stateName = clickedState.mName {
            Logger.log("You clicked state \(stateName)")
            manualSetSearchText(text: stateName)
            closeAutoSuggestionView()
            closeKeyboard()
            mPresenter?.search(query: clickedState.mCode, radius: nil, type: SearchType.State)
            //TODO get all dealers with this state
            
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if (segue.identifier == "showDealerDetail") {
            if let dealerDetailViewController = segue.destination as? DealerDetailViewController {
                
                let updatedFoundDealers = moveToFront(dealers: mFoundDealers, dealer: mSelectedDealer)
                dealerDetailViewController.mSelectedDealer = mSelectedDealer
                dealerDetailViewController.mFoundDealers = updatedFoundDealers
            }
        }
    }
    
    func moveToFront(dealers: [Dealer]?, dealer: Dealer?) -> [Dealer]? {
        guard var foundDealers = dealers, let selectedDealer = dealer else {
            return dealers
        }
        var index = 0
        for dealer in foundDealers {
            if dealer.mID == selectedDealer.mID {
                foundDealers.remove(at: index)
            }
            index += 1
        }
        foundDealers.insert(selectedDealer, at: 0)
        return foundDealers
    }
    
    func handleDealerSuggestionClicked(dealerSuggestion: SearchSuggestion<Dealer>) {
        if let clickedDealer = dealerSuggestion.mData, let dealerName = clickedDealer.mBusinessName {
            Logger.log("You clicked dealer \(dealerName)")
            manualSetSearchText(text: dealerName)
            closeAutoSuggestionView()
            closeKeyboard()
            
            var dealerArray = [Dealer]()
            dealerArray.append(clickedDealer)
            mFoundDealers = dealerArray
            viewAllResultsButton.isHidden = true
            loadSelectedDealerMapMarker(dealer: clickedDealer)
            //loadDealerMapMarkers(dealers: [clickedDealer])
        }
    }
    
    func manualSetSearchText(text:String?) {
        mIsManuallyChangingSearchText = true
        mSearchTextField.text = text
    }
    
    func closeAutoSuggestionView() {
        setAutoSuggestViewHeight(rowCount: 0)
        mSuggestions?.removeAll()
        mSuggestionView?.reloadData()
    }
    
    func initView() {
        //initPickers()
        initSearchTypeViews()
        initSearchBar()
        initAutoSuggestView()
    }
    
    func onCurrentLocationPermissionDenied() {
        
    }
    
    func onCurrentLocationPermissionAccepted() {
        let searchTypeOption = SearchTypeOption(title: "Current Location", type: SearchType.CurrentLocation)
        guard let currentLocationIndex = mTypeImpl.getIndexForValue(value: searchTypeOption) else {
            return
        }
        //mSearchTypePicker.selectRow(currentLocationIndex, inComponent: 0, animated: true)
        //updateRadiusPickerState(enable: true)
        updateSearchTextFieldState(enable: false)
        mIsReadyForAutoCurrentLocationSearch = true
    }
    
    func onCurrentLocationLoaded() {
        guard let ready = mIsReadyForAutoCurrentLocationSearch else {
            return
        }
        if (ready){
            mIsReadyForAutoCurrentLocationSearch = false
            searchForDealers()
        }
    }
    
    func handleInitPickerStates(searchType: SearchType?) {
        guard let initialSearchType = searchType else {
            return
        }
        
        switch (initialSearchType) {
        case SearchType.State,
             SearchType.RetailerName:
            updateSearchTextFieldState(enable: true)
            Logger.log("Disabling radius picker and enabling search text field.")
            break
        case SearchType.City,
             SearchType.ZipCode:
            updateSearchTextFieldState(enable: true)
            Logger.log("Enabling radius picker and enabling search text field.")
            break
        case SearchType.CurrentLocation:
            updateSearchTextFieldState(enable: false)
            //Possibly run the search by current location here
            break
        }
    }
    /*
    func updateRadiusPickerState(enable: Bool) {
        mSearchRadiusPicker.isUserInteractionEnabled = enable
        
        if (enable) {
            mSearchRadiusPicker.alpha = 1
        } else {
            mSearchRadiusPicker.alpha = 0.5
        }

    }
    */
    func updateSearchTextFieldState(enable: Bool) {
        mSearchTextField.isUserInteractionEnabled = enable
        mSearchTextField.isEnabled = enable
        manualSetSearchText(text: "")
        
        if (!enable) {
            //manualSetSearchText(text: "")
        } else {
            mSearchTextField.becomeFirstResponder()
        }
    }
    
    func updateSearchTextFieldPlaceholder(searchType: SearchType) {
        
        switch (searchType) {
        case .RetailerName:
            mSearchTextField.placeholder = "Search by Retailer Name"
        case .State:
            mSearchTextField.placeholder = "Search by State"
        case .City:
            mSearchTextField.placeholder = "Search by City"
        case .ZipCode:
            mSearchTextField.placeholder = "Search by Zip Code"
        case .CurrentLocation:
            mSearchTextField.placeholder = "Using Current Location"
        }
    }
    
    func initPickerToolbar() {
        let pickerToolbar = UIToolbar()
        pickerToolbar.sizeToFit()
        
        let pickerDoneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(self.onPickerDoneClicked))
        pickerToolbar.setItems([pickerDoneButton], animated: false)
        pickerToolbar.isUserInteractionEnabled = true
        mSearchTypeTextField.inputAccessoryView = pickerToolbar
    }
    
    @objc func onPickerDoneClicked() {
        Logger.log("onPickerDoneClicked")
        mSearchTypeTextField.resignFirstResponder()
        guard let searchTypeOption = mCurrentSearchTypeOption, let searchType = searchTypeOption.mType else {
            return
        }
        
        switch (searchType) {
        case SearchType.State,
             SearchType.RetailerName:
            updateSearchTextFieldState(enable: true)
            Logger.log("Disabling radius picker and enabling search text field.")
            break
        case SearchType.City,
             SearchType.ZipCode:
            updateSearchTextFieldState(enable: true)
            Logger.log("Enabling radius picker and enabling search text field.")
            break
        case SearchType.CurrentLocation:
            updateSearchTextFieldState(enable: false)
            searchForDealers()
            break
        }
        
        updateSearchTextFieldPlaceholder(searchType: searchType)
        closeAutoSuggestionView()
    }
    
    func handleSearchTypePickerSelected(searchTypeOption: SearchTypeOption?) {
        guard let searchType = searchTypeOption?.mType else {
            Logger.log("Unable to unwrap search type from optional in search type picker selected method.")
            return
        }
        Logger.log("Search type is \(searchType)")
        mCurrentSearchTypeOption = searchTypeOption
        mSearchTypeTextField.text = searchTypeOption?.mTitle
    }
    
    @IBAction func onViewAllResultsClicked(_ sender: Any) {
        mSelectedDealer = nil
        self.performSegue(withIdentifier: "showDealerDetail", sender: self)
    }
    
    
}
