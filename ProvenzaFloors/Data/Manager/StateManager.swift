//
//  StateManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/30/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class StateManager {
    
    static var sInstance:StateManager? = nil
    var mStates: [State]?
    
    static func getInstance() -> StateManager? {
        guard sInstance != nil else {
            sInstance = StateManager()
            return sInstance
        }
        
        return sInstance
    }
    
    init() {
        initStates()
    }
    
    func getAllStatesStartingWith(substring: String?) -> [State]? {
        guard let queryString = substring, let states = mStates else {
            return nil
        }
        
        var foundStates = [State]()
        for state in states {
            if let stateName = state.mName, stateName.uppercased().hasPrefix(queryString.uppercased()) {
                foundStates.append(state)
            }
        }
        
        return foundStates
    }
    
    func initStates() {
        mStates = [State]()
        mStates?.append(State(code:"AL", name: "ALABAMA"))
        mStates?.append(State(code:"AK", name: "ALASKA"))
        mStates?.append(State(code:"AZ", name: "ARIZONA"))
        mStates?.append(State(code:"CA", name: "CALIFORNIA"))
        mStates?.append(State(code:"CO", name: "COLORADO"))
        mStates?.append(State(code:"CT", name: "CONNECTICUT"))
        mStates?.append(State(code:"DE", name: "DELAWARE"))
        mStates?.append(State(code:"DC", name: "DISTRICT OF COLUMBIA"))
        mStates?.append(State(code:"FL", name: "FLORIDA"))
        mStates?.append(State(code:"GA", name: "GEORGIA"))
        mStates?.append(State(code:"HI", name: "HAWAII"))
        mStates?.append(State(code:"ID", name: "IDAHO"))
        mStates?.append(State(code:"IL", name: "ILLINOIS"))
        mStates?.append(State(code:"IN", name: "INDIANA"))
        mStates?.append(State(code:"IA", name: "IOWA"))
        mStates?.append(State(code:"KS", name: "KANSAS"))
        mStates?.append(State(code:"KY", name: "KENTUCKY"))
        mStates?.append(State(code:"LA", name: "LOUISIANA"))
        mStates?.append(State(code:"ME", name: "MAINE"))
        mStates?.append(State(code:"MD", name: "MARYLAND"))
        mStates?.append(State(code:"MA", name: "MASSACHUSETTS"))
        mStates?.append(State(code:"MI", name: "MICHIGAN"))
        mStates?.append(State(code:"MN", name: "MINNESOTA"))
        mStates?.append(State(code:"MO", name: "MISSOURI"))
        mStates?.append(State(code:"MT", name: "MONTANA"))
        mStates?.append(State(code:"NE", name: "NEBRASKA"))
        mStates?.append(State(code:"NV", name: "NEVADA"))
        mStates?.append(State(code:"NH", name: "NEW HAMPSHIRE"))
        mStates?.append(State(code:"NJ", name: "NEW JERSEY"))
        mStates?.append(State(code:"NM", name: "NEW MEXICO"))
        mStates?.append(State(code:"NY", name: "NEW YORK"))
        mStates?.append(State(code:"NC", name: "NORTH CAROLINA"))
        mStates?.append(State(code:"ND", name: "NORTH DAKOTA"))
        mStates?.append(State(code:"OH", name: "OHIO"))
        mStates?.append(State(code:"OK", name: "OKLAHOMA"))
        mStates?.append(State(code:"OR", name: "OREGON"))
        mStates?.append(State(code:"PA", name: "PENNSYLVANIA"))
        mStates?.append(State(code:"RI", name: "RHODE ISLAND"))
        mStates?.append(State(code:"SC", name: "SOUTH CAROLINA"))
        mStates?.append(State(code:"SD", name: "SOUTH DAKOTA"))
        mStates?.append(State(code:"TN", name: "TENNESSEE"))
        mStates?.append(State(code:"TX", name: "TEXAS"))
        mStates?.append(State(code:"UT", name: "UTAH"))
        mStates?.append(State(code:"VT", name: "VERMONT"))
        mStates?.append(State(code:"WA", name: "WASHINGTON"))
        mStates?.append(State(code:"VA", name: "VIRGINIA"))
        mStates?.append(State(code:"WV", name: "WEST VIRGINIA"))
        mStates?.append(State(code:"WI", name: "WISCONSIN"))
        mStates?.append(State(code:"WY", name: "WYOMING"))
        mStates?.append(State(code:"GU", name: "GUAM"))
        mStates?.append(State(code:"PR", name: "PUERTO RICO"))
        mStates?.append(State(code:"VI", name: "VIRGIN ISLANDS"))
        mStates?.append(State(code:"AB", name: "ALBERTA"))
        mStates?.append(State(code:"BC", name: "BRITISH COLUMBIA"))
        mStates?.append(State(code:"MB", name: "MANITOBA"))
        mStates?.append(State(code:"NB", name: "NEW BRUNSWICK"))
        mStates?.append(State(code:"NF", name: "NEWFOUNDLAND"))
        mStates?.append(State(code:"NT", name: "NORTHWEST TERRITORIES"))
        mStates?.append(State(code:"NS", name: "NOVA SCOTIA"))
        mStates?.append(State(code:"ON", name: "ONTARIO"))
        mStates?.append(State(code:"PE", name: "PRINCE EDWARDS ISLANDS"))
        mStates?.append(State(code:"QC", name: "QUEBEC"))
        mStates?.append(State(code:"SK", name: "SASKATCHEWAN"))
        mStates?.append(State(code:"YT", name: "YUKON TERRITORY"))
        mStates?.append(State(code:"AS", name: "AMERICAN SAMOA"))
        mStates?.append(State(code:"AR", name: "ARKANSAS"))
        mStates?.append(State(code:"FM", name: "FEDERATED STATES OF MICRONESIA"))
        mStates?.append(State(code:"MH", name: "MARSHALL ISLANDS"))
        mStates?.append(State(code:"MP", name: "NORTHERN MARIANA ISLANDS"))
        mStates?.append(State(code:"MS", name: "MISSISSIPPI"))
        mStates?.append(State(code:"PW", name: "PALAU"))
    }
    
}
