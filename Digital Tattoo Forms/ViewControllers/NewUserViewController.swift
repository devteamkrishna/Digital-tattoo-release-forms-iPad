//
//  NewUserViewController.swift
//  Digital Tattoo Forms
//
//  Created by mac31 on 20/08/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift


class NewUserViewController: UIViewController {
    
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    @IBOutlet weak var txtDob: UITextField!
    @IBOutlet weak var txtPhoneNumber: UITextField!
    @IBOutlet weak var txtOthers: UITextField!
    @IBOutlet weak var viewMale: UIView!
    @IBOutlet weak var viewFemale: UIView!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var imgBackToHome: UIImageView!
    @IBOutlet weak var lblBackToHome: UILabel!
    @IBOutlet weak var btnMale: UIButton!
    @IBOutlet weak var imgMale: UIImageView!
    @IBOutlet weak var lblMale: UILabel!
    @IBOutlet weak var lblFemale: UILabel!
    @IBOutlet weak var btnFemale: UIButton!
    @IBOutlet weak var imgFemale: UIImageView!
    @IBOutlet weak var btnGoogleCheckUncheck: UIButton!
    @IBOutlet weak var btnBingCheckUncheck: UIButton!
    @IBOutlet weak var btnYelpCheckUncheck: UIButton!
    @IBOutlet weak var btnFacebookCheckUncheck: UIButton!
    @IBOutlet weak var btnInstagramCheckUncheck: UIButton!
    @IBOutlet weak var btnFriendCheckUncheck: UIButton!
    @IBOutlet weak var btnReturnCheckUncheck: UIButton!
    @IBOutlet weak var btnWalkingByCheckUncheck: UIButton!
    @IBOutlet weak var btnReferredByAnotherShop: UIButton!
    @IBOutlet weak var btnOtherInternetCheckUncheck: UIButton!
    @IBOutlet weak var btnOthersCheckUncheck: UIButton!
    
    var artistId = ""
    var tattooArtistName = ""
    var location = ""
    var tattooDescription = ""
    var type = ""
    var price = ""
    var idProofImage = UIImage()
    var gender = "Male"
    var style = ToastStyle()
    
    let borderColor = UIColor.init(red: 62/255.0, green: 70/255.0, blue: 86/255.0, alpha: 1).cgColor
    var color = UIColor.init(red: 190, green: 186, blue: 194, alpha: 1).cgColor
    var sunbmitBtnColor = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    var datePicker = UIDatePicker()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        setupData()
        
    }
    
    func setupData() {
        if SharedData.shared.currentCustomerOperation == .edit {
            let user = SharedData.shared.currentCustomer
            txtName.text = user.name
            txtAddress.text = user.address
            txtDob.text = user.dob
            txtPhoneNumber.text = user.phone
            gender = user.gender
            if gender == "Male"{
                btnMale.sendActions(for: .touchUpInside)
            }else{
                btnFemale.sendActions(for: .touchUpInside)
            }
            /*
             user.name = txtName.text ?? ""
                        user.address = txtAddress.text ?? ""
                        user.dob = txtDob.text ?? ""
                        user.phone = txtPhoneNumber.text ?? ""
                        user.gender = gender
             */
            
        }
    }
    
    @IBAction func btnMaleClicked(_ sender: UIButton) {
        self.gender = "Male"
        self.imgMale.image = UIImage.init(named: "male")
        self.imgFemale.image = UIImage.init(named: "venus")
    }
    
    
    @IBAction func btnFemaleClicked(_ sender: UIButton) {
        self.gender = "Female"
        self.imgMale.image = UIImage.init(named: "male-1")
        self.imgFemale.image = UIImage.init(named: "female")
    }
    
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        self.view.endEditing(true)
        if self.txtName.text?.isEmpty ?? true {
            self.view.makeToast("Please enter name", duration: 3.0, position: .bottom, style: style)
        }
        else if self.txtAddress.text?.isEmpty ?? true {
            self.view.makeToast("Please enter address", duration: 3.0, position: .bottom, style: style)
        }
        else if self.txtDob.text?.isEmpty ?? true {
            self.view.makeToast("Please select DOB", duration: 3.0, position: .bottom, style: style)
        }
        else if !Helper.validDateFormat(txtDob.text ?? "") {
            self.view.makeToast("Please enter date in MM/dd/yyyy format", duration: 3.0, position: .bottom, style: style)
        }
        else if !(btnGoogleCheckUncheck.isSelected) && !(btnBingCheckUncheck.isSelected) && !(btnYelpCheckUncheck.isSelected) && !(btnFacebookCheckUncheck.isSelected) && !(btnInstagramCheckUncheck.isSelected) && !(btnFriendCheckUncheck.isSelected) && !(btnReturnCheckUncheck.isSelected) && !(btnWalkingByCheckUncheck.isSelected) && !(btnOtherInternetCheckUncheck.isSelected) && !(btnOthersCheckUncheck.isSelected) && !(btnReferredByAnotherShop.isSelected) {
            self.view.makeToast("Please select how did you hear about us?", duration: 3.0, position: .bottom, style: style)
        }
        else {
            var hearAboutUsVal: String?
            if btnGoogleCheckUncheck.isSelected {
                hearAboutUsVal = "Google"
            }
            else if btnBingCheckUncheck.isSelected {
                hearAboutUsVal = "Bing"
            }
            else if btnYelpCheckUncheck.isSelected {
                hearAboutUsVal = "Yelp"
            }
            else if btnFacebookCheckUncheck.isSelected {
                hearAboutUsVal = "Facebook"
            }
            else if btnInstagramCheckUncheck.isSelected {
                hearAboutUsVal = "Instagram"
            }
            else if btnFriendCheckUncheck.isSelected {
                hearAboutUsVal = "Friend"
            }
            else if btnReturnCheckUncheck.isSelected {
                hearAboutUsVal = "Return"
            }
            else if btnWalkingByCheckUncheck.isSelected {
                hearAboutUsVal = "Walking By"
            }
            else if btnReferredByAnotherShop.isSelected {
                hearAboutUsVal = "Referred by another shop (\(txtOthers.text ?? ""))"
            }
            else if btnOtherInternetCheckUncheck.isSelected {
                hearAboutUsVal = "Other Internet"
            }
            else if btnOthersCheckUncheck.isSelected {
                hearAboutUsVal = "Other (\(txtOthers.text ?? ""))"
            }
            
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "IllnessViewController") as! IllnessViewController
            let user = SharedData.shared.currentCustomer
            user.name = txtName.text ?? ""
            user.address = txtAddress.text ?? ""
            user.dob = txtDob.text ?? ""
            user.phone = txtPhoneNumber.text ?? ""
            user.gender = gender
            user.hearAboutUs = hearAboutUsVal ?? ""
            SharedData.shared.currentCustomer = user
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func btnCheckUncheckClicked(_ sender: UIButton) {
        if !(sender.isSelected) {
            sender.isSelected = true
        }else {
            sender.isSelected = false
        }
        
        if sender.tag == 8 || sender.tag == 10 {
            self.txtOthers.isHidden = false
            self.txtOthers.text = ""
            self.txtOthers.becomeFirstResponder()
        }
        else {
            self.txtOthers.isHidden = true
            self.txtOthers.resignFirstResponder()
        }
        
        for i in 0...10 {
            if i != sender.tag {
                switch i {
                case 0:
                    btnGoogleCheckUncheck.isSelected = false
                case 1:
                    btnBingCheckUncheck.isSelected = false
                case 2:
                    btnYelpCheckUncheck.isSelected = false
                case 3:
                    btnFacebookCheckUncheck.isSelected = false
                case 4:
                    btnInstagramCheckUncheck.isSelected = false
                case 5:
                    btnFriendCheckUncheck.isSelected = false
                case 6:
                    btnReturnCheckUncheck.isSelected = false
                case 7:
                    btnWalkingByCheckUncheck.isSelected = false
                case 8:
                    btnReferredByAnotherShop.isSelected = false
                case 9:
                    btnOtherInternetCheckUncheck.isSelected = false
                case 10:
                    btnOthersCheckUncheck.isSelected = false
                default:
                    print("none")
                }
            }
        }
    }
    
    @objc func datePickerValueChanged(datePicker: UIDatePicker) {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        let strDate = formatter.string(from: datePicker.date)
        self.txtDob.text = strDate
    }
    
    /// mask example: `+X (XXX) XXX-XXXX`
    func format(with mask: String, phone: String) -> String {
        let numbers = phone.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        var result = ""
        var index = numbers.startIndex // numbers iterator

        // iterate over the mask characters until the iterator of numbers ends
        for ch in mask where index < numbers.endIndex {
            if ch == "X" {
                // mask requires a number in this place, so take the next one
                result.append(numbers[index])

                // move numbers iterator to the next index
                index = numbers.index(after: index)

            } else {
                result.append(ch) // just append a mask character
            }
        }
        return result
    }
}

extension NewUserViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let text = textField.text else { return false }
            let newString = (text as NSString).replacingCharacters(in: range, with: string)
            textField.text = format(with: "(XXX) XXX-XXXX", phone: newString)
            return false
    }
}

extension NewUserViewController {
    func designUI() {
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        
        self.txtName.layer.borderColor = borderColor
        self.txtName.layer.borderWidth = 0.5
        self.txtAddress.layer.borderColor = borderColor
        self.txtAddress.layer.borderWidth = 0.5
        self.txtDob.layer.borderColor = borderColor
        self.txtDob.layer.borderWidth = 0.5
        self.txtPhoneNumber.layer.borderColor = borderColor
        self.txtPhoneNumber.layer.borderWidth = 0.5
        
        self.viewMale.layer.borderColor = borderColor
        self.viewMale.layer.borderWidth = 0.5
        self.viewFemale.layer.borderColor = borderColor
        self.viewFemale.layer.borderWidth = 0.5
        self.btnSubmit.layer.borderColor = sunbmitBtnColor
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnSubmit.layer.borderWidth = 2.0
        
        let paddingViewName = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtName.frame.height))
        self.txtName.leftView = paddingViewName
        self.txtName.leftViewMode = .always
        let paddingViewAddress = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtAddress.frame.height))
        self.txtAddress.leftView = paddingViewAddress
        self.txtAddress.leftViewMode = .always
        let paddingViewDob = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtDob.frame.height))
        self.txtDob.leftView = paddingViewDob
        self.txtDob.leftViewMode = .always
        let paddingViewPhone = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtPhoneNumber.frame.height))
        self.txtPhoneNumber.leftView = paddingViewPhone
        self.txtPhoneNumber.leftViewMode = .always
        
        self.lblBackToHome.isUserInteractionEnabled = true
        self.lblBackToHome.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        self.imgBackToHome.isUserInteractionEnabled = true
        self.imgBackToHome.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        //self.txtDob.delegate = self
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
    
    //ADD UIDATEPICKER
    func pickUpDate(_ textField : UITextField) {
        // DatePicker
        self.datePicker = UIDatePicker(frame:CGRect(x: 0, y: 0, width: self.view.frame.size.width, height: 216))
        self.datePicker.backgroundColor = UIColor.white
        self.datePicker.datePickerMode = .date
        self.datePicker.maximumDate = Date()
        if #available(iOS 14, *) {
            self.datePicker.preferredDatePickerStyle = .compact
            self.datePicker.sizeToFit()
        }
        textField.inputView = self.datePicker
        
        // ToolBar
        let toolBar = UIToolbar()
        toolBar.barStyle = .default
        toolBar.isTranslucent = true
        toolBar.tintColor = UIColor(red: 92/255, green: 120/255, blue: 255/255, alpha: 1)
        toolBar.sizeToFit()
        // Adding Button ToolBar
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneClick))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelClick))
        toolBar.setItems([cancelButton, spaceButton, doneButton], animated: false)
        toolBar.isUserInteractionEnabled = true
        textField.inputAccessoryView = toolBar
    }
    
    @objc func doneClick() {
        let dateFormatter1 = DateFormatter()
        dateFormatter1.dateFormat = "MM/dd/yyyy"
        self.txtDob.text = dateFormatter1.string(from: datePicker.date)
        self.txtDob.resignFirstResponder()
    }
    
    @objc func cancelClick() {
        self.txtDob.resignFirstResponder()
    }
}
