//
//  CurrentPlanViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 15/10/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit

class CurrentPlanViewController: UIViewController {
    
    @IBOutlet weak var viewFreePlan: UIView!
    @IBOutlet weak var viewPremiumPlan: UIView!
    @IBOutlet weak var lblPremium: UILabel!
    @IBOutlet weak var lblFreePrice: UILabel!
    @IBOutlet weak var lblPremiumPrice: UILabel!
    @IBOutlet weak var lblDeactivate: UILabel!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var btnUpgradePlan: UIButton!
    
    var isFreePlan = true
    var customerCount = ""
    var subscriptionDate = ""
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    let lblColor = UIColor.init(red: 90/255.0, green: 128/255.0, blue: 204/255.0, alpha: 1)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        
    }
    
    
    @IBAction func btnUpgradePlanClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "SelectPlanViewController") as! SelectPlanViewController
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
}


extension CurrentPlanViewController {
    
    func designUI() {
        
        self.viewFreePlan.layer.borderColor = color
        self.viewFreePlan.layer.borderWidth = 0.5
        self.viewPremiumPlan.layer.borderColor = color
        self.viewPremiumPlan.layer.borderWidth = 0.5
        
        self.btnUpgradePlan.layer.borderColor = self.color
        self.btnUpgradePlan.layer.cornerRadius = 4
        self.btnUpgradePlan.layer.borderWidth = 2.0
        
        if isFreePlan
        {
            viewFreePlan.isHidden = false
            viewPremiumPlan.isHidden = true
            btnUpgradePlan.isHidden = false
            
            let freeStr = "Free Trial"
            let attributedString = NSMutableAttributedString.init(string: freeStr)
            attributedString.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.lightGray], range: _NSRange.init(location: 0, length: 4))
            self.lblPremium.attributedText = attributedString
            lblDeactivate.text = "Click on the button below to upgrade your plan."
            let custCount = customerCount.isEmpty ? 0 : Int(customerCount) ?? 0
            self.lblFreePrice.text = "You have left with \(30 - custCount) forms."
        }
        else
        {
            viewFreePlan.isHidden = true
            viewPremiumPlan.isHidden = false
            btnUpgradePlan.isHidden = true
            
            let premiumStr = "Premium Plan"
            let attributedStringPr = NSMutableAttributedString.init(string: premiumStr)
            attributedStringPr.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.lightGray], range: _NSRange.init(location: 0, length: 7))
            self.lblPremium.attributedText = attributedStringPr
            
            let priceStr = "$20 \nPer Month"
            let attributedStringPrice = NSMutableAttributedString.init(string: priceStr)
            attributedStringPrice.addAttributes([NSAttributedString.Key.font: UIFont.init(name: "Poppins-SemiBold", size: 20) ?? UIFont.systemFont(ofSize: 20)], range: _NSRange.init(location: 4, length: 10))
            self.lblPremiumPrice.attributedText = attributedStringPrice
            
            
            let str = "Auto renewable date is \(subscriptionDate),\nto deactivate plan click here."
            let attributedStringDeactivate = NSMutableAttributedString.init(string: str)
            attributedStringDeactivate.addAttributes([NSAttributedString.Key.foregroundColor: self.lblColor], range: _NSRange.init(location: 54, length: 10))
            attributedStringDeactivate.addAttributes([NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue], range: _NSRange.init(location: 54, length: 10))
            self.lblDeactivate.attributedText = attributedStringDeactivate
            self.lblDeactivate.isUserInteractionEnabled = true
            self.lblDeactivate.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleSettings)))
        }
        
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        self.lblDeactivate.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer.init(target: self, action: #selector(tappedOnLabel(_:)))
        tapGesture.numberOfTouchesRequired = 1
        self.lblDeactivate.addGestureRecognizer(tapGesture)
        
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func handleSettings() {
        if let url = URL.init(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    @objc func tappedOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let text = self.lblDeactivate.text else { return }
        let numberRange = (text as NSString).range(of: "click here")
        if gesture.didTapAttributedTextInLabel(label: self.lblDeactivate, inRange: numberRange) {
            Helper.showOKCancelAlertWithCompletion(onVC: self, title: "Alert", message: "Are you sure you want to deactivate your plan?", btnOkTitle: "Deactivate", btnCancelTitle: "Cancel") {
                print("hogya")
            }
        } else {
            print("okha")
        }
    }
}

extension UITapGestureRecognizer {
    func didTapAttributedTextInLabel(label: UILabel, inRange targetRange: NSRange) -> Bool {
        guard let attributedText = label.attributedText else { return false }
        
        let mutableStr = NSMutableAttributedString.init(attributedString: attributedText)
        mutableStr.addAttributes([NSAttributedString.Key.font : label.font!], range: NSRange.init(location: 0, length: attributedText.length))
        
        // Create instances of NSLayoutManager, NSTextContainer and NSTextStorage
        let layoutManager = NSLayoutManager()
        let textContainer = NSTextContainer(size: CGSize.zero)
        let textStorage = NSTextStorage(attributedString: mutableStr)
        
        // Configure layoutManager and textStorage
        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)
        
        // Configure textContainer
        textContainer.lineFragmentPadding = 0.0
        textContainer.lineBreakMode = label.lineBreakMode
        textContainer.maximumNumberOfLines = label.numberOfLines
        let labelSize = label.bounds.size
        textContainer.size = labelSize
        
        // Find the tapped character location and compare it to the specified range
        let locationOfTouchInLabel = self.location(in: label)
        let textBoundingBox = layoutManager.usedRect(for: textContainer)
        let textContainerOffset = CGPoint(x: (labelSize.width - textBoundingBox.size.width) * 0.5 - textBoundingBox.origin.x,
                                          y: (labelSize.height - textBoundingBox.size.height) * 0.5 - textBoundingBox.origin.y);
        let locationOfTouchInTextContainer = CGPoint(x: locationOfTouchInLabel.x - textContainerOffset.x,
                                                     y: locationOfTouchInLabel.y - textContainerOffset.y);
        let indexOfCharacter = layoutManager.characterIndex(for: locationOfTouchInTextContainer, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
        return NSLocationInRange(indexOfCharacter, targetRange)
    }
}
