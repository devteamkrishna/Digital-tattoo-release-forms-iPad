//
//  AdminDetailsViewController.swift
//  Digital Tattoo Forms
//
//  Created by Mac48 on 05/11/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift
import SwiftyJSON
import SwiftyDropbox
class AdminDetailsViewController: UIViewController {
    
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var txtShopName: UITextField!
    @IBOutlet weak var txtShopOwnerName: UITextField!
    @IBOutlet weak var txtShopAddress: UITextField!
    @IBOutlet weak var txtPhoneNumber: UITextField!
    @IBOutlet var deleteAcnt: UIButton!
    
    @IBOutlet weak var dropbox: UIButton!
    var model = UserModel()
    var style = ToastStyle()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.designUI()
    }
    
    
    @IBAction func dropboxButtonClicked(_ sender: Any) {
        // New: OAuth 2 code flow with PKCE that grants a short-lived token with scopes.
        let scopeRequest = ScopeRequest(scopeType: .user, scopes: ["account_info.read","files.metadata.write","files.metadata.read","files.content.write","files.content.read","file_requests.write","file_requests.read"], includeGrantedScopes: false)
        DropboxClientsManager.authorizeFromControllerV2(
            UIApplication.shared,
            controller: self,
            loadingStatusDelegate: nil,
            openURL: { (url: URL) -> Void in UIApplication.shared.open(url, options: [:], completionHandler: nil) },
            scopeRequest: scopeRequest
        )
    }
    
    @IBAction func deleteAcntButtonClicked(_ sender: Any) {
        Helper.showOKCancelAlertWithCompletion(onVC: self, title: "Delete Account", message: "Are you sure you want to delete your account?", btnOkTitle: "Yes", btnCancelTitle: "No", onOk: {
            print("asasass")
            self.deleteAccount()
        })
    }
}

extension AdminDetailsViewController {
    func designUI() {
        
        self.model = UserModel().getUserData() ?? UserModel()
        
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        txtShopName.text = model.shopName
        txtShopOwnerName.text = model.shopOwnerName
        txtShopAddress.text = model.shopAddress
        txtPhoneNumber.text = model.phoneNumber
        
        self.txtPhoneNumber.delegate = self
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        self.view.endEditing(true)
        if self.txtShopName.text?.isEmpty ?? true {
            self.view.makeToast("Please enter shop name", duration: 3.0, position: .bottom, style: style)
        } else if self.txtShopOwnerName.text?.isEmpty ?? true {
            self.view.makeToast("Please enter shop owner name", duration: 3.0, position: .bottom, style: style)
        } else if self.txtShopAddress.text?.isEmpty ?? true {
            self.view.makeToast("Please enter shop address", duration: 3.0, position: .bottom, style: style)
        }else if self.txtPhoneNumber.text?.isEmpty ?? true {
            self.view.makeToast("Please enter phone number", duration: 3.0, position: .bottom, style: style)
        }else if let phoneError = self.txtPhoneNumber.text!.checkPhoneNumberError() {
            self.view.makeToast(phoneError, duration: 3.0, position: .bottom, style: style)
        } else {
            //         self.editAdminDetails()
            self.updateAdminDetails()
            
        }
        
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
}

//MARk:- TEXT FIELD DELEGATE
extension AdminDetailsViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == self.txtPhoneNumber  {
            let allowedCharacters = CharacterSet(charactersIn:"0123456789")
            let characterSet = CharacterSet(charactersIn: string)
            return allowedCharacters.isSuperset(of: characterSet)
        }
        return true
    }
}

//MARK:- API CALL
extension AdminDetailsViewController {
    
    func updateAdminDetails(){
        if WSManager.isConnectedToInternet(){
            let adminId = UserDefaults.standard.integer(forKey: "adminId")
            var body = [String:String]()
            body.updateValue("\(adminId)", forKey: "adminId")
            body.updateValue(txtShopName.text ?? "", forKey: "shopName")
            body.updateValue(txtShopOwnerName.text ?? "", forKey: "shopOwnerName")
            body.updateValue(txtShopAddress.text ?? "", forKey: "shopAddress")
            body.updateValue(txtPhoneNumber.text ?? "", forKey: "phoneNumber")
            navigationController?.view.makeToastActivity(.center)
            WSManager.wsCallEditAdminDetailsNew(body, success: { (response) in
                
                for i in 0..<response.count {
                    let data = response[i]
                    
                    UserModel().updateUserData(key: "shopName", value: data["shopName"] as? String ?? "")
                    UserModel().updateUserData(key: "shopAddress", value: data["shopAddress"] as? String ?? "")
                    UserModel().updateUserData(key: "phoneNumber", value: data["phone"] as? String ?? "")
                    UserModel().updateUserData(key: "shopOwnerName", value: data["shopOwnerName"] as? String ?? "")
                    Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Your account has been updated successfully.", btnOkTitle: "OK") {
                        self.navigationController?.popViewController(animated: true)
                        self.txtShopName.text = ""
                        self.txtShopOwnerName.text = ""
                        self.txtShopAddress.text = ""
                        self.txtPhoneNumber.text = ""
                    }
                    
                    self.navigationController?.view.hideToastActivity()
                }
                
            }) { (error) in
                self.navigationController?.view.hideToastActivity()
                self.view.makeToast(error.localizedDescription, duration: 3.0, position: .bottom, style: self.style)
            }
        }else{
            self.view.makeToast("Please check your internet connection", duration: 3.0, position: .bottom, style: self.style)
        }
    }
    
    //MARK:- <----------   DELETE ACCOUNT API IMPLEMENTATION  ---------->
    func deleteAccount()  {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["id":adminId as AnyObject ]
            
            WSManager.wsCallDeleteAccount(params) { (response, message) in
                if (response["status"] as? String == "1") {
                    self.navigationController?.view.hideToastActivity()
                    UserDefaults.standard.removeObject(forKey: "adminId")
                    UserDefaults.standard.synchronize()
                    self.navigationController?.popToViewController(ofClass: HomeViewController.self)

                }
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
    /*
     func editAdminDetails() {
     if WSManager.isConnectedToInternet() {
     self.navigationController?.view.makeToastActivity(.center)
     let params: [String: AnyObject] = ["shopName": self.txtShopName.text as AnyObject,
     "shopAddress": self.txtShopAddress.text as AnyObject,
     "phoneNumber": self.txtPhoneNumber.text as AnyObject,
     "shopOwnerName": self.txtShopOwnerName.text as AnyObject]
     WSManager.wsCallEditAdminDetails(params, success: { (response, message) in
     for i in 0..<response.count {
     let dict = response[i]
     self.navigationController?.view.hideToastActivity()
     if let adminId = dict["adminId"] as? Int {
     UserDefaults.standard.set(adminId, forKey: "adminId")
     var responseValue = params
     responseValue["adminId"] = adminId as AnyObject
     let data = JSON(responseValue)
     UserModel().updateUserData(key: "shopName", value: data["shopName"].stringValue)
     UserModel().updateUserData(key: "shopAddress", value: data["shopAddress"].stringValue)
     UserModel().updateUserData(key: "phoneNumber", value: data["phoneNumber"].stringValue)
     UserModel().updateUserData(key: "shopOwnerName", value: data["shopOwnerName"].stringValue)
     
     Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Your account has been updated successfully.", btnOkTitle: "OK") {
     self.navigationController?.popViewController(animated: true)
     self.txtShopName.text = ""
     self.txtShopOwnerName.text = ""
     self.txtShopAddress.text = ""
     self.txtPhoneNumber.text = ""
     
     }
     }
     }
     
     }) { (error) in
     print(error.localizedDescription)
     self.navigationController?.view.hideToastActivity()
     self.view.makeToast(error.localizedDescription, duration: 3.0, position: .bottom, style: self.style)
     }
     
     } else {
     
     }
     }
     */
}

extension UINavigationController {
    
    func popToViewController(ofClass: AnyClass, animated: Bool = true) {
        if let vc = viewControllers.filter({$0.isKind(of: ofClass)}).last {
            popToViewController(vc, animated: animated)
        }
    }
}
