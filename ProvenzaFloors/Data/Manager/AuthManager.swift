//
//  AuthManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation
import Firebase

class AuthManager {
    
    var mIsLoggedIn:Bool?
    
    static var sInstance:AuthManager? = nil
    
    static func getInstance() -> AuthManager? {
        guard sInstance != nil else {
            sInstance = AuthManager()
            return sInstance
        }
        
        return sInstance
    }
    
    
    func login(onSuccess: @escaping ()->Void, onFailure: @escaping ()->Void) {
        if let signedIn = mIsLoggedIn, signedIn == true {
            Logger.log("Already signed in!")
            onSuccess()
            return
        }
        
        Auth.auth().signInAnonymously() { (authResult, authError) in
            guard let error = authError else {
                self.mIsLoggedIn = true
                onSuccess()
                Logger.log("Login success!")
                return
            }
            
            self.mIsLoggedIn = false
            onFailure()
            Logger.log("Login resulted in error \(error)")
        }
    }
    
    func isLoggedIn() -> Bool? {
        return mIsLoggedIn
    }
    
    
}
