//
//  AdminSettingViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 04/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift

class AdminSettingViewController: UIViewController {

    @IBOutlet weak var btnCheckPlan: UIButton!
    @IBOutlet weak var btnUpgradePlan: UIButton!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var txtAdminPasscod: UITextField!
    @IBOutlet weak var viewAdmin: UIView!
    @IBOutlet weak var viewArtist: UIView!
    @IBOutlet weak var txtArtistPasscode: UITextField!
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    var style = ToastStyle()
    var subscriptionStatus = ""
    var customerCount = ""
    var subscriptionDate = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        getubscriptionStatusAPI()
        addNotification()
        txtAdminPasscod.text = SharedData.shared.adminPassword
        txtArtistPasscode.text = SharedData.shared.artistPassword
    }
    
    func addNotification()
    {
        NotificationCenter.default.addObserver(self, selector: #selector(notificationOnInterviewComplete), name: .planUpgraded, object: nil)
        
    }
    
    @objc func notificationOnInterviewComplete(_ notification : Notification)
    {
        getubscriptionStatusAPI()
    }
    
    @IBAction func btnUpgradePlanClicked(_ sender: UIButton) {
        if subscriptionStatus == "1"// premium plan
        {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "You are already subscribed with premium plan.", btnOkTitle: "OK") {
                       
            }
        }
        else
        {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "SelectPlanViewController") as! SelectPlanViewController
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func btnCheckPlanClicked(_ sender: UIButton) {
        if subscriptionStatus == "1"// premium plan
        {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "CurrentPlanViewController") as! CurrentPlanViewController
            vc.isFreePlan = false
            vc.customerCount = customerCount
            vc.subscriptionDate = subscriptionDate
            self.navigationController?.pushViewController(vc, animated: true)
        }
        else //if subscriptionStatus == "0"// free plan
        {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "CurrentPlanViewController") as! CurrentPlanViewController
            vc.isFreePlan = true
            vc.customerCount = customerCount
            vc.subscriptionDate = subscriptionDate
            self.navigationController?.pushViewController(vc, animated: true)
        }
//        else
//        {
//            getubscriptionStatusAPI()
//        }
        
    }
    
    @IBAction func btnUpdateAdminasscodeClicked(_ sender: UIButton) {
        view.endEditing(true)
        if self.txtAdminPasscod.text?.isEmpty ?? true {
            self.view.makeToast("Please enter admin passcode", duration: 3.0, position: .bottom, style: style)
        }else if self.txtAdminPasscod.text?.count != 4 {
            self.view.makeToast("Admin passcode must contain 4 digits", duration: 3.0, position: .bottom, style: style)
        }
        else{
            updateAdminPasscode()
        }
    }
    @IBAction func btnUpdateArtitPasscodeClicked(_ sender: UIButton) {
          view.endEditing(true)
          if self.txtArtistPasscode.text?.isEmpty ?? true {
               self.view.makeToast("Please enter artist passcode", duration: 3.0, position: .bottom, style: style)
           }else if self.txtArtistPasscode.text?.count != 4 {
               self.view.makeToast("Artist passcode must contain 4 digits", duration: 3.0, position: .bottom, style: style)
           }
           else
          {
            updateArtistPasscode()
        }
    }
    
    @IBAction func btnAdminClicked(_ sender: UIButton) {
        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AdminDetailsViewController") as! AdminDetailsViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

extension AdminSettingViewController {
    func designUI() {
        self.txtAdminPasscod.delegate = self
        self.txtArtistPasscode.delegate = self

        let paddingViewAdmin = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtAdminPasscod.frame.height))
            self.txtAdminPasscod.leftView = paddingViewAdmin
            self.txtAdminPasscod.leftViewMode = .always
            self.viewAdmin.layer.borderColor = color
            self.viewAdmin.layer.borderWidth = 0.5
            
            let paddingViewArtist = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtArtistPasscode.frame.height))
            self.txtArtistPasscode.leftView = paddingViewArtist
            self.txtArtistPasscode.leftViewMode = .always
            self.viewArtist.layer.borderColor = color
            self.viewArtist.layer.borderWidth = 0.5
            
            self.imgBack.isUserInteractionEnabled = true
            self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
            
        self.btnUpgradePlan.layer.cornerRadius = 4.0
        self.btnUpgradePlan.layer.borderColor = self.color
        self.btnUpgradePlan.layer.borderWidth = 2.0
        self.btnCheckPlan.layer.cornerRadius = 4.0
        self.btnCheckPlan.layer.borderColor = self.color
        self.btnCheckPlan.layer.borderWidth = 2.0
        }
        
        @objc func handleBackClick() {
            self.navigationController?.popViewController(animated: true)
        }
}
extension AdminSettingViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let maxLength = 4
            let currentString: NSString = textField.text! as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
    }
}
extension AdminSettingViewController{
    func updateAdminPasscode()//update_admin_passcode
    {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["id" : adminId as AnyObject ,"passcode": txtAdminPasscod.text as AnyObject]
            WSManager.wsCallUpdatePasscode("update_admin_passcode",params, success: { (response, message) in
               self.navigationController?.view.hideToastActivity()
               if response {
                SharedData.shared.adminPassword = self.txtAdminPasscod.text ?? ""
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Admin passcode has been updated", btnOkTitle: "OK") {
                               
                    }
                }
            }) { (error) in
                print(error.localizedDescription)
                self.navigationController?.view.hideToastActivity()
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: error.localizedDescription, btnOkTitle: "OK") {
                    
                }
            }
            
        } else {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Check Internet connection", btnOkTitle: "OK") {
                
            }
        }
    }

    func updateArtistPasscode()
    {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["id" : adminId as AnyObject ,"passcode": txtArtistPasscode.text as AnyObject]
            WSManager.wsCallUpdatePasscode("update_artist_passcode",params, success: { (response, message) in
               self.navigationController?.view.hideToastActivity()
               if response {
                SharedData.shared.artistPassword = self.txtArtistPasscode.text ?? ""
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Artist passcode has been updated", btnOkTitle: "OK") {
                           
                }
                }
            }) { (error) in
                print(error.localizedDescription)
                self.navigationController?.view.hideToastActivity()
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: error.localizedDescription, btnOkTitle: "OK") {
                    
                }
            }
            
        } else {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Check Internet connection", btnOkTitle: "OK") {
                
            }
        }
    }
    
    func getubscriptionStatusAPI()
    {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["adminId" : adminId as AnyObject]
            WSManager.wsCallGetSubscription(params, success: { (response, message) in
               self.navigationController?.view.hideToastActivity()
                if let sub_status = response["sub_status"] as? Int {
                    self.subscriptionStatus = "\(sub_status)"
                }
                if let customer_count = response["customer_count"] as? Int {
                    self.customerCount = "\(customer_count)"
                }
                if let subscriptionDate = response["subscriptionDate"] as? String {
                    self.subscriptionDate = subscriptionDate
                }
            }) { (error) in
                print(error.localizedDescription)
                self.navigationController?.view.hideToastActivity()
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: error.localizedDescription, btnOkTitle: "OK") {
                    
                }
            }
            
        } else {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Check Internet connection", btnOkTitle: "OK") {
                
            }
        }
    }

    
}
