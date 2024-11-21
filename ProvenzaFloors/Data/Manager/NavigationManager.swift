//
//  NavigationManager.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 1/1/19.
//  Copyright © 2019 Codelikely. All rights reserved.
//

import Foundation

class NavigationManager{
    
    var mNavigatable: Navigatable?
    
    static var sInstance:NavigationManager? = nil
    
    static func getInstance() -> NavigationManager? {
        guard sInstance != nil else {
            sInstance = NavigationManager()
            return sInstance
        }
        
        return sInstance
    }
    
    func setActiveNavigatable(navigatable: Navigatable?){
        mNavigatable = navigatable
    }
    
    func handleNavigationAction(actionUrl: String?){
        Logger.log("This is the actionUrl: \(actionUrl)")
        //let navigationTarget = parseActionUrl(actionUrl: "pf://dealerViewController?title=Dealers")
        let navigationTarget = parseActionUrl(actionUrl: actionUrl)
        mNavigatable?.navigate(navigationTarget: navigationTarget)
       
    }
    
    func parseActionUrl(actionUrl: String?) -> NavigationTarget?
    {
        
        var navigationTarget = NavigationTarget()
        guard let url = actionUrl else {
            return nil
        }
        var urlComponents = url.components(separatedBy: "://")
        if (urlComponents.count != 2) {
            return nil
        }
        //productViewController?productName=Image Three&collectionName=African Plains"
        let viewControllerUrl = urlComponents[1]
        let viewControllerUrlComponents = viewControllerUrl.components(separatedBy: "?")
        let targetViewControllerId = viewControllerUrlComponents[0]
        navigationTarget.mTargetViewControllerId = targetViewControllerId
        if(viewControllerUrlComponents.count == 2){
            let viewControllerParameterComponents = viewControllerUrlComponents[1].components(separatedBy: "&")
            for parameterComponent in viewControllerParameterComponents{
                let parameterComponentComponents = parameterComponent.components(separatedBy: "=")
                let parameterName = parameterComponentComponents[0]
                let parameterValue = parameterComponentComponents[1]
                navigationTarget.addNavigationExtra(parameterName: parameterName, parameter: parameterValue)
            }
        }
        
        return navigationTarget
    }
    
}

class NavigationTarget {
    
    var mTargetViewControllerId: String?
    var mNavigationExtras: [String: Any]?
    
    init(){
        mNavigationExtras = [String: Any]()
    }
    
    func addNavigationExtra(parameterName: String?, parameter: String?){
        guard let name = parameterName, let value = parameter, let navigationExtras = mNavigationExtras else {
            return
        }
        
        mNavigationExtras?.updateValue(value, forKey: name)
    }
    
}

protocol Navigatable{
    func navigate(navigationTarget: NavigationTarget?)
}
