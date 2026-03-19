//
//  PasscodeViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 04/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift

protocol updateTextFieldNameDelegate {
    func updateText(textStr:String)
}

class PasscodeViewController: UIViewController {

    @IBOutlet weak var txtPasscode: UITextField!
    @IBOutlet weak var btnForgotPasscode: UIButton!
    @IBOutlet weak var btnsubmit: UIButton!
    @IBOutlet weak var imgBack: UIImageView!
    var textDelegate:updateTextFieldNameDelegate?
    enum FromViewController
    {
        case newCustomer
        case existingCustomer
        case admin
        case waitingList
    }
    var isFrom = FromViewController.admin
    var delegate: HomeViewDelegate?
    
    var color = UIColor.init(red: 190, green: 186, blue: 194, alpha: 1).cgColor
    let btnColor = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        
    }
    
    @IBAction func btnForgotPasswordClicked(_ sender: UIButton) {
        forgotPasswordAPI()
    }

    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        view.endEditing(true)

        if txtPasscode.text?.count != 4
        {
            self.view.makeToast("Passcode must contain 4 digits", duration: 3.0, position: .bottom, style:  ToastStyle())
            }
        else
        {
            hitAPI()
        }
    }
    
    func openNextScreen()
    {
      //  txtPasscode.text = ""
        view.endEditing(true)
        
        self.textDelegate?.updateText(textStr: self.txtPasscode.text ?? "")
        self.navigationController?.popViewController(animated: false)
        self.delegate?.passcodeSuccess(isFrom: isFrom)
    }
    
    func hitAPI()
    {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["id" : adminId as AnyObject]
            WSManager.wsCallVerifyPasscode(params, success: { (response, message) in
               self.navigationController?.view.hideToastActivity()
                
                if let admin_pass = response["admin_pass"] as? String, let artist_pass = response["artist_pass"] as? String {
                    SharedData.shared.adminPassword = admin_pass
                    SharedData.shared.artistPassword = artist_pass == "0" ? "" : artist_pass
                    if self.isFrom == .waitingList {
                        if admin_pass == self.txtPasscode.text || artist_pass == self.txtPasscode.text {
                            self.openNextScreen()
                        }
                        else {
                            self.show(message: "Invalid Passcode")
                        }
                    }
                    else if self.isFrom == .admin
                    {
                        if admin_pass == self.txtPasscode.text {
                  
                            self.openNextScreen()
                        }
                        else {
                            self.show(message: "Invalid Passcode")
                        }
                    }
                    else if admin_pass == self.txtPasscode.text || artist_pass == self.txtPasscode.text
                    {
                        self.openNextScreen()
                    }
                    else{
                        Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Invalid Passcode", btnOkTitle: "OK") {
                            
                        }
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
    
    func show(message: String){
        Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: message, btnOkTitle: "OK") {
            
        }
    }
    
    func forgotPasswordAPI()
    {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["email" : UserModel().getUserData()?.email as AnyObject]
            WSManager.wsCallForgotPassword(params, success: { (response, message) in
               self.navigationController?.view.hideToastActivity()
               Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Your passcode has been sent on your registered email address.", btnOkTitle: "OK") {
                   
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

extension PasscodeViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let maxLength = 4
            let currentString: NSString = textField.text! as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
    }
}
extension PasscodeViewController {
    func designUI() {
        self.txtPasscode.delegate = self
        self.txtPasscode.layer.borderColor = color
        self.txtPasscode.layer.borderWidth = 0.5
        self.btnsubmit.layer.borderColor = btnColor
        self.btnsubmit.layer.cornerRadius = 4.0
        self.btnsubmit.layer.borderWidth = 2
        
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}
