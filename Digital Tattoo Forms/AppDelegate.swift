//
//  AppDelegate.swift
//  Digital Tattoo Forms
//
//  Created by mac31 on 20/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
import SwiftyDropbox
import SwiftyStoreKit
@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    let productId = "com.digitaltattooforms.100"
    let sharedSecrect = "2d813e6a1b184f7cb9f37b3c5a81f41a"

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        // key needs to be specified in info.plist also
        DropboxClientsManager.setupWithAppKey(Constants.dropboxAppKey)
        
        
//        DropboxClientsManager.setupWithAppKey("gt1oyoc0bu0xlwd")
        IQKeyboardManager.shared.isEnabled = true
        // hnmvimdysatq3jt
//        DropboxClientsManager.setupWithAppKey("jzxr0je7a288vr0")
        
        verifyPurchase()
        // see notes below for the meaning of Atomic / Non-Atomic
        SwiftyStoreKit.completeTransactions(atomically: true) { purchases in
            for purchase in purchases {
                switch purchase.transaction.transactionState {
                case .purchased, .restored:
                    if purchase.needsFinishTransaction {
                        // Deliver content from server, then:
                        SwiftyStoreKit.finishTransaction(purchase.transaction)
                    }
                    // Unlock content
                case .failed, .purchasing, .deferred:
                    break // do nothing
                @unknown default:
                    break // do nothing
                }
            }
        }
        
        
        
        /*
        for family in UIFont.familyNames {

            let sName: String = family as String
            print("family: \(sName)")
                    
            for name in UIFont.fontNames(forFamilyName: sName) {
                print("name: \(name as String)")
            }
        }
        */
        return true
    }

    func verifyPurchase() {
        let appleValidator = AppleReceiptValidator(service: .production, sharedSecret: sharedSecrect)
        SwiftyStoreKit.verifyReceipt(using: appleValidator) { result in
            switch result {
            case .success(let receipt):
                // Verify the purchase of a Subscription
                let purchaseResult = SwiftyStoreKit.verifySubscription(
                    ofType: .autoRenewable, // or .nonRenewing (see below)
                    productId: self.productId,
                    inReceipt: receipt)
                    
                switch purchaseResult {
                case .purchased(let expiryDate, let items):
                    if items.count > 0 {
                        self.upgradeSubscription(items[0].purchaseDate)
                    }
                    print("\(self.productId) is valid until \(expiryDate)\n\(items)\n")
                case .expired(let expiryDate, let items):
                    print("\(self.productId) is expired since \(expiryDate)\n\(items)\n")
                case .notPurchased:
                    print("The user has never purchased \(self.productId)")
                }

            case .error(let error):
                print("Receipt verification failed: \(error)")
            }
        }
    }
    
    // MARK: UISceneSession Lifecycle

//    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
//        // Called when a new scene session is being created.
//        // Use this method to select a configuration to create the new scene with.
//        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
//    }
//
//    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
//        // Called when the user discards a scene session.
//        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
//        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
//    }

// func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
//        let oauthCompletion: DropboxOAuthCompletion = {
//          if let authResult = $0 {
//              switch authResult {
//              case .success:
//                  print("Success! User is logged into DropboxClientsManager.")
//              case .cancel:
//                  print("Authorization flow was manually canceled by user!")
//              case .error(_, let description):
//                  print("Error: \(String(describing: description))")
//              }
//          }
//        }
//        let canHandleUrl = DropboxClientsManager.handleRedirectURL(url, completion: oauthCompletion)
//        return canHandleUrl
//    }
    
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        let oauthCompletion: DropboxOAuthCompletion = {
            if let authResult = $0 {
                switch authResult {
                case .success:
                    print("Success! User is logged into DropboxClientsManager.")
                case .cancel:
                    print("Authorization flow was manually canceled by user!")
                case .error(_, let description):
                    print("Error: \(String(describing: description))")
                }
            }
        }
        
        let canHandleUrl = DropboxClientsManager.handleRedirectURL(url, includeBackgroundClient: false, completion: oauthCompletion)
        return canHandleUrl
    }
    
    func application(_ application: UIApplication, handleOpen url: URL) -> Bool {
        print("openUrl \(url)")
        let oauthCompletion: DropboxOAuthCompletion = {
                   if let authResult = $0 {
                       switch authResult {
                       case .success:
                           print("Success! User is logged into DropboxClientsManager.")
                       case .cancel:
                           print("Authorization flow was manually canceled by user!")
                       case .error(_, let description):
                           print("Error: \(String(describing: description))")
                       }
                   }
                 }
        DropboxClientsManager.handleRedirectURL(url, includeBackgroundClient: false, completion: oauthCompletion)
                 return true
    }

    func application(_ application: UIApplication, open url: URL, sourceApplication: String?, annotation: Any) -> Bool {
        print("openUrl \(url)")
        let oauthCompletion: DropboxOAuthCompletion = {
          if let authResult = $0 {
              switch authResult {
              case .success:
                  print("Success! User is logged into DropboxClientsManager.")
              case .cancel:
                  print("Authorization flow was manually canceled by user!")
              case .error(_, let description):
                  print("Error: \(String(describing: description))")
              }
          }
        }
        DropboxClientsManager.handleRedirectURL(url, includeBackgroundClient: false, completion: oauthCompletion)
        return true
    }
}

// MARK: - API CALL
extension AppDelegate {
    func upgradeSubscription(_ date: Date) {
        if WSManager.isConnectedToInternet() {
            let adminId = UserDefaults.standard.integer(forKey: "adminId")
            let params: [String: AnyObject] = ["adminId" : adminId as AnyObject,
                                               "subscriptionDate" : date.description as AnyObject]
            WSManager.wsCallAdminUpdatePlan(params, success: { (response, message) in
                print(response)
            }) { (error) in
                print(error)
            }
        }
    }
}
