//
//  SelectPlanViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 15/10/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import StoreKit
import SwiftyStoreKit
class SelectPlanViewController: UIViewController {

    @IBOutlet weak var lblPremiumPrice: UILabel!
    @IBOutlet weak var viewOne: UIView!
    @IBOutlet weak var viewTwo: UIView!
    @IBOutlet weak var lblFreeTrial: UILabel!
    @IBOutlet weak var lblPremiunPlan: UILabel!
    @IBOutlet weak var btnFree: UIButton!
    @IBOutlet weak var btnPremium: UIButton!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var imgFree: UIImageView!
    @IBOutlet weak var imgPremium: UIImageView!
    @IBOutlet weak var btnContinue: UIButton!
    @IBOutlet weak var lblFreePrice: UILabel!
    
    let productId = "com.digitaltattooforms.100"
    let sharedSecrect = "2d813e6a1b184f7cb9f37b3c5a81f41a"
    var delegate: HomeViewDelegate?
    var iapManager = IAPManager.shared
    var productsArray = [SKProduct]()

    //28 31 38
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    let unselectedBorderColor = UIColor.init(red: 28/255.0, green: 31/255.0, blue: 38/255.0, alpha: 1).cgColor
    var isFreePlanSelected = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        loadProducts()
        //setProducts()
    }
    

    @IBAction func btnPremiumClicked(_ sender: UIButton) {
        self.premiumPlan()
    }
    
    @IBAction func btnFreeClicked(_ sender: UIButton) {
        self.freePlan()
    }
    
    @IBAction func btnRestorePurchaseClicked(_ sender: UIButton) {
        SwiftyStoreKit.restorePurchases(atomically: true) { results in
            if results.restoreFailedPurchases.count > 0 {
                print("Restore Failed: \(results.restoreFailedPurchases)")
            }
            else if results.restoredPurchases.count > 0 {
                print("Restore Success: \(results.restoredPurchases)")
                self.upgradeSubscription()
            }
            else {
                print("Nothing to Restore")
            }
        }
    }
    
    @IBAction func btnContinueClicked(_ sender: UIButton) {
        self.continueSelectPlan()
    }
    
    @IBAction func termsOfServiceClicked(_sender: UIButton) {
        guard let url = URL(string: Constants.termsAndConditions) else { return }
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    @IBAction func privacyPolicyClicked(_ sender: UIButton) {
        guard let url = URL(string: Constants.privacyPolicy) else { return }
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    func loadProducts(){
        SwiftyStoreKit.retrieveProductsInfo([productId]) { result in
            if let product = result.retrievedProducts.first {
                let priceString = product.localizedPrice!
                print("Product: \(product.localizedDescription), price: \(priceString)")
                
                let locale = Locale.current
                let currencySymbol = locale.currencySymbol!
                
                self.lblPremiumPrice.text = priceString
                self.lblFreePrice.text = "\(currencySymbol) 0"
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("Error: \(result.error?.localizedDescription ?? "")")
            }
        }
    }
    
    func buySubscription(){
        let id = productId
        let secrect = sharedSecrect
        SwiftyStoreKit.purchaseProduct(productId, atomically: true) { result in
            switch result {
            case .success(let purchase):
                // Deliver content from server, then:
                if purchase.needsFinishTransaction {
                    SwiftyStoreKit.finishTransaction(purchase.transaction)
                }
                let appleValidator = AppleReceiptValidator(service: .production, sharedSecret: secrect)
                SwiftyStoreKit.verifyReceipt(using: appleValidator) { result in
                    switch result {
                    case .success(let receipt):
                        let purchaseResult = SwiftyStoreKit.verifySubscription(
                            ofType: .autoRenewable,
                            productId: id,
                            inReceipt: receipt)
                        
                        switch purchaseResult {
                        case .purchased(let expiryDate, _):
                            print("Product is valid until \(expiryDate)")
                            self.upgradeSubscription()
                        case .expired(let expiryDate, _):
                            print("Product is expired since \(expiryDate)")
                        case .notPurchased:
                            print("This product has never been purchased")
                        }
                    case .error(let error):
                        print("Verify receipt failed: \(error)")
                    }
                }
            case .error(let error):
                switch error.code {
                case .unknown: print("Unknown error. Please contact support")
                case .clientInvalid: print("Not allowed to make the payment")
                case .paymentCancelled: break
                case .paymentInvalid: print("The purchase identifier was invalid")
                case .paymentNotAllowed: print("The device is not allowed to make the payment")
                case .storeProductNotAvailable: print("The product is not available in the current storefront")
                case .cloudServicePermissionDenied: print("Access to cloud service information is not allowed")
                case .cloudServiceNetworkConnectionFailed: print("Could not connect to the network")
                case .cloudServiceRevoked: print("User has revoked permission to use this cloud service")
                default: print((error as NSError).localizedDescription)
                }
            }
        }
    }
}

extension SelectPlanViewController {
    func designUI() {
        self.viewOne.layer.borderColor = color
        self.viewOne.layer.borderWidth = 0.5
        self.viewTwo.layer.borderColor = color
        self.viewTwo.layer.borderWidth = 0.5
        
        self.freePlan()
        
        let freeStr = "Free Trial"
        let attributedString = NSMutableAttributedString.init(string: freeStr)
        attributedString.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.lightGray], range: _NSRange.init(location: 0, length: 4))
        self.lblFreeTrial.attributedText = attributedString
        
        let premiumStr = "Premium Plan"
        let attributedStringPr = NSMutableAttributedString.init(string: premiumStr)
        attributedStringPr.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.lightGray], range: _NSRange.init(location: 0, length: 7))
        self.lblPremiunPlan.attributedText = attributedStringPr
        
        //Poppins-SemiBold
        let priceStr = "$20 \nPer Month"
        let attributedStringPrice = NSMutableAttributedString.init(string: priceStr)
        attributedStringPrice.addAttributes([NSAttributedString.Key.font: UIFont.init(name: "Poppins-SemiBold", size: 20) ?? UIFont.systemFont(ofSize: 20)], range: _NSRange.init(location: 4, length: 10))
        self.lblPremiumPrice.attributedText = attributedStringPrice
        
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    func freePlan() {
        isFreePlanSelected = true
        self.btnFree.layer.cornerRadius = 4
        self.btnFree.layer.borderWidth = 2.0
        self.btnFree.layer.borderColor = self.color
        self.btnPremium.layer.cornerRadius = 4
        self.btnPremium.layer.borderWidth = 2.0
        self.btnPremium.layer.borderColor = self.unselectedBorderColor
        self.imgFree.image = UIImage.init(named: "pannprice")
        self.imgPremium.image = UIImage.init(named: "bricebg")
    }
    
    func premiumPlan() {
        isFreePlanSelected = false
        self.btnFree.layer.cornerRadius = 4
        self.btnFree.layer.borderWidth = 2.0
        self.btnFree.layer.borderColor = self.unselectedBorderColor
        self.btnPremium.layer.cornerRadius = 4
        self.btnPremium.layer.borderWidth = 2.0
        self.btnPremium.layer.borderColor = self.color
        self.imgFree.image = UIImage.init(named: "bricebg")
        self.imgPremium.image = UIImage.init(named: "pannprice")
    }
    
    func setProducts()
    {
        iapManager.setProductIds(ids: [productId])
        iapManager.fetchAvailableProducts { [weak self](products)   in
        guard let sSelf = self else {return}
            sSelf.productsArray = products
        }
    }
    
    func continueSelectPlan()
    {
        if isFreePlanSelected
        {
            if self.delegate == nil{// from upgrade plan
                if let viewControllers: [UIViewController] = self.navigationController?.viewControllers
                {
                    for aViewController in viewControllers {
                        if(aViewController is AdminSettingViewController)
                        {
                            self.navigationController!.popToViewController(aViewController, animated: false)
                        }
                    }
                }
            }
            else // from sign up
            {
                self.delegate?.planSelected()
            }
        }
        else
        {
            if !isFreePlanSelected {
                self.buySubscription()
                return
            }
        }
    }
    
    func upgradeSubscription() {
        if WSManager.isConnectedToInternet() {
            self.navigationController?.view.makeToastActivity(.center)
            let adminId = UserDefaults.standard.integer(forKey: "adminId")
            let params: [String: AnyObject] = ["adminId" : adminId as AnyObject,
                                               "subscriptionDate" : Date().description as AnyObject]
            WSManager.wsCallAdminUpdatePlan(params, success: { (response, message) in
                self.navigationController?.view.hideToastActivity()
                if response {
                    if self.delegate == nil {
                        if let viewControllers: [UIViewController] = self.navigationController?.viewControllers
                        {
                            for aViewController in viewControllers {
                                if(aViewController is AdminSettingViewController)
                                {
                                    self.navigationController!.popToViewController(aViewController, animated: false)
                                }
                            }
                        }
                        NotificationCenter.default.post(name:.planUpgraded, object: true)
                    }
                    else
                    {
                        self.delegate?.planSelected()
                    }
                }
            }) { (error) in
                print(error.localizedDescription)
                self.navigationController?.view.hideToastActivity()
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: error.localizedDescription, btnOkTitle: "OK") {
                    
                }
            }
        }
        else
        {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Check Internet connection", btnOkTitle: "OK") {
                
            }
        }
    }
}
