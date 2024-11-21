//
//  AppDelegate.swift
//  ProvenzaFloors
//
//  Created by saeed pourazari on 11/24/18.
//  Copyright © 2018 Codelikely. All rights reserved.
//

import UIKit
import Firebase
import GoogleMaps

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        FirebaseApp.configure()
        GMSServices.provideAPIKey("AIzaSyCNyYX6If51MqqbwwDkNS5weAj5zVAvZa4")
        
        let navigationBarAttributes = [NSAttributedString.Key.font: UIFont(name: "SFUIText-Light", size: 14)!]
        let barButtonItemAttributes = [NSAttributedString.Key.font: UIFont(name: "SFUIText-Regular", size: 12)!]
        UINavigationBar.appearance().titleTextAttributes = navigationBarAttributes
        
        UIBarButtonItem.appearance().setTitleTextAttributes(barButtonItemAttributes, for: .normal)
        
        return true
    }

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
        FavoriteManager.getInstance()?.saveFavoritesToLocalData()
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
        FavoriteManager.getInstance()?.saveFavoritesToLocalData()
        
    }


}

//Family: SF UI Text Font names: ["SFUIText-Medium", "SFUIText-Light", "SFUIText-Regular", "SFUIText-Semibold"]
