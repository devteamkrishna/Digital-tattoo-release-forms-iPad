//
//  AddAdminDetailsViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 03/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift
import SwiftyJSON

protocol HomeViewDelegate
{
    func signUpSuccess()
    func planSelected()
    func passcodeSuccess(isFrom: PasscodeViewController.FromViewController)
}


class AddAdminDetailsViewController: UIViewController {
    
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var txtShopName: UITextField!
    @IBOutlet weak var txtShopOwnerName: UITextField!
    @IBOutlet weak var txtShopAddress: UITextField!
    @IBOutlet weak var txtPhoneNumber: UITextField!
    @IBOutlet weak var txtPasscode: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var imgBack: UIImageView!
    
    var delegate: HomeViewDelegate?
    
    let borderColor = UIColor.init(red: 62/255.0, green: 70/255.0, blue: 86/255.0, alpha: 1).cgColor
    var color = UIColor.init(red: 190, green: 186, blue: 194, alpha: 1).cgColor
    let bordercolor = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    var style = ToastStyle()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        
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
        }else if let phoneError = self.txtPhoneNumber.text!.checkPhoneNumberError(){
            self.view.makeToast(phoneError, duration: 3.0, position: .bottom, style: style)
        } else if self.txtPasscode.text?.isEmpty ?? true {
            self.view.makeToast("Please enter passcode", duration: 3.0, position: .bottom, style: style)
        }else if self.txtPasscode.text?.count != 4 {
            self.view.makeToast("Passcode must contain 4 digits", duration: 3.0, position: .bottom, style: style)
        }else if self.txtEmail.text?.isEmpty ?? true {
            self.view.makeToast("Please enter email", duration: 3.0, position: .bottom, style: style)
        } else if isValidEmail(self.txtEmail.text ?? "") == false {
            self.view.makeToast("Please enter valid email address", duration: 3.0, position: .bottom, style: style)
        } else {
            self.addAdminDetails()
            
        }
        
        //        let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "AdminHomeViewController") as! AdminHomeViewController
        //        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func termsAndConditionsClicked(_ sender: UIButton) {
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
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
    
}


extension AddAdminDetailsViewController {
    func designUI() {
        self.btnSubmit.layer.borderWidth = 2.0
        self.btnSubmit.layer.borderColor = self.color
        
        let paddingViewShopName = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtShopName.frame.height))
        self.txtShopName.leftView = paddingViewShopName
        self.txtShopName.leftViewMode = .always
        self.txtShopName.layer.borderColor = borderColor
        self.txtShopName.layer.borderWidth = 0.5
        
        let paddingViewShopOwnerName = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtShopOwnerName.frame.height))
        self.txtShopOwnerName.leftView = paddingViewShopOwnerName
        self.txtShopOwnerName.leftViewMode = .always
        self.txtShopOwnerName.layer.borderColor = borderColor
        self.txtShopOwnerName.layer.borderWidth = 0.5
        
        let paddingViewShopAddress = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtShopAddress.frame.height))
        self.txtShopAddress.leftView = paddingViewShopAddress
        self.txtShopAddress.leftViewMode = .always
        self.txtShopAddress.layer.borderColor = borderColor
        self.txtShopAddress.layer.borderWidth = 0.5
        
        let paddingViewPhoneNumber = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtPhoneNumber.frame.height))
        self.txtPhoneNumber.leftView = paddingViewPhoneNumber
        self.txtPhoneNumber.leftViewMode = .always
        self.txtPhoneNumber.layer.borderColor = borderColor
        self.txtPhoneNumber.layer.borderWidth = 0.5
        
        let paddingViewPasscode = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtPasscode.frame.height))
        self.txtPasscode.leftView = paddingViewPasscode
        self.txtPasscode.leftViewMode = .always
        self.txtPasscode.layer.borderColor = borderColor
        self.txtPasscode.layer.borderWidth = 0.5
        
        let paddingViewEmail = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtEmail.frame.height))
        self.txtEmail.leftView = paddingViewEmail
        self.txtEmail.leftViewMode = .always
        self.txtEmail.layer.borderColor = borderColor
        self.txtEmail.layer.borderWidth = 0.5
        
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        self.txtPhoneNumber.delegate = self
        self.txtPasscode.delegate = self
        
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnSubmit.layer.borderColor = self.color
        self.btnSubmit.layer.borderWidth = 2.0
        
        self.view.isUserInteractionEnabled = true
        self.view.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleViewClick)))
    }
    
    @objc func handleViewClick() {
        DispatchQueue.main.async {
            self.view.endEditing(true)
        }
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}

//MARk:- TEXT FIELD DELEGATE
extension AddAdminDetailsViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == self.txtPhoneNumber  {
            let allowedCharacters = CharacterSet(charactersIn:"0123456789")
            let characterSet = CharacterSet(charactersIn: string)
            return allowedCharacters.isSuperset(of: characterSet)
        } else if textField == self.txtPasscode {
            let maxLength = 4
            let currentString: NSString = self.txtPasscode.text! as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
        }
        return true
    }
}


//MARK:- API CALL
extension AddAdminDetailsViewController {
    func addAdminDetails() {
        if WSManager.isConnectedToInternet() {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["shopName": self.txtShopName.text as AnyObject,
                                               "shopAddress": self.txtShopAddress.text as AnyObject,
                                               "phoneNumber": self.txtPhoneNumber.text as AnyObject,
                                               "passcode": self.txtPasscode.text as AnyObject,
                                               "email": self.txtEmail.text as AnyObject,
                                               "shopOwnerName": self.txtShopOwnerName.text as AnyObject]
            WSManager.wsCallAddAdminDetails(params, success: { (response, message) in
                for i in 0..<response.count {
                    let dict = response[i]
                    self.navigationController?.view.hideToastActivity()
                    if let adminId = dict["adminId"] as? Int {
                        UserDefaults.standard.set(adminId, forKey: "adminId")
                        var responseValue = params
                        responseValue["adminId"] = adminId as AnyObject
                        let data = JSON(responseValue)
                        UserModel().saveUserData(data)
//                        UserModel().updateUserData(key: "shopOwnerName", value: self.txtShopName.text!)
                        Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Your account has been created successfully.", btnOkTitle: "OK") {
                            //self.navigationController?.popViewController(animated: true)
                            self.txtShopName.text = ""
                            self.txtShopOwnerName.text = ""
                            self.txtShopAddress.text = ""
                            self.txtPhoneNumber.text = ""
                            self.txtPasscode.text = ""
                            self.txtEmail.text = ""
                            
                            self.delegate?.signUpSuccess()
                        }
                    }
                
                    if let adminId = dict["adminId"] as? String {
                        UserDefaults.standard.set(adminId, forKey: "adminId")
                        var responseValue = params
                        responseValue["adminId"] = adminId as AnyObject
                        let data = JSON(responseValue)
                        UserModel().saveUserData(data)
                        UserModel().updateUserData(key: "shopOwnerName", value: self.txtShopName.text!)
                        
                        self.txtShopName.text = ""
                        self.txtShopOwnerName.text = ""
                        self.txtShopAddress.text = ""
                        self.txtPhoneNumber.text = ""
                        self.txtPasscode.text = ""
                        self.txtEmail.text = ""
                        
                        self.delegate?.signUpSuccess()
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
}
