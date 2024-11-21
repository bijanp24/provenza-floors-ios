//
//  Logger.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 12/27/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class Logger {
    
    static let DEBUG_MODE = false
    
    static func log(_ msg: String) {
        if (DEBUG_MODE) {
            print(msg)
        }
    }
    
    static func defaultErrorClosure(_ closureName: String, _ closureLineNumber: Int) -> Void {
        log("Error block occurred from closure \(closureName) on line \(closureLineNumber)")
    }
    
}
