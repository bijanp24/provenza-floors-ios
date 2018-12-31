//
//  JsonUtil.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import Foundation

class JsonUtil {
    
    static func getJsonMap(rawData: Data) -> [String: Any]? {
        guard let jsonMappingOptional = try? JSONSerialization.jsonObject(with: rawData, options: []) as? [String: Any] else {
            Logger.log("getJsonMap first optional unwrap failed")
            return nil
        }
        
        return jsonMappingOptional
    }
    
    static func getJsonArrayMap(rawData: Data) -> [[String: Any]]? {
        guard let jsonMappingOptional = try? JSONSerialization.jsonObject(with: rawData, options: []) as? [[String: Any]] else {
            Logger.log("getJsonMap first optional unwrap failed")
            return nil
        }
        
        return jsonMappingOptional
    }
    
}
