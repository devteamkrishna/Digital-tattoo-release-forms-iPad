//
//  IllnessViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 02/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit
import Toast_Swift

class IllnessViewController: UIViewController {
    
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var swichIchthyosis: UISwitch!
    @IBOutlet weak var swichAcne: UISwitch!
    @IBOutlet weak var swichSkinInfection: UISwitch!
    @IBOutlet weak var switchAids: UISwitch!
    @IBOutlet weak var swichPregnant: UISwitch!
    @IBOutlet weak var swichRash: UISwitch!
    @IBOutlet weak var switchHeartDisease: UISwitch!
    @IBOutlet weak var switchHighBloodPressure: UISwitch!
    @IBOutlet weak var switchDiabetes: UISwitch!
    @IBOutlet weak var switchAlcohol: UISwitch!
    @IBOutlet weak var switchProneToFaintness: UISwitch!
    @IBOutlet weak var switchEpilepsy: UISwitch!
    @IBOutlet weak var switchAutoImmunity: UISwitch!
    @IBOutlet weak var txtEmail: UITextField!
    
    var tattooArtistName = ""
    var location = ""
    var tattooDescription = ""
    var type = ""
    var price = ""
    var idProofImage = UIImage()
    var Name = ""
    var address = ""
    var dob = ""
    var phoneNumber = ""
    var gender = ""
    var artistId = ""
    var signatureImage = UIImage()
    
    let borderColor = UIColor.init(red: 62/255.0, green: 70/255.0, blue: 86/255.0, alpha: 1).cgColor
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    var arrIlness = Set<String>()
    var style = ToastStyle()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.designUI()
        setupData()
    }
    
    func setupData() {
        if SharedData.shared.currentCustomerOperation == .edit {
            let user = SharedData.shared.currentCustomer
            for illness in user.illness {
                switch(illness){
                case "Rash":
                    swichRash.setOn(true, animated: false)
                    swichRashValueChanged(swichRash)
                case "Pregnant":
                    swichPregnant.setOn(true, animated: false)
                    swichPregnantValueChanged(swichPregnant)
                case "Aids":
                    switchAids.setOn(true, animated: false)
                    switchAidsValueChanged(switchAids)
                case "Skin Infection":
                    swichSkinInfection.setOn(true, animated: false)
                    switchSkinInfectionValueChanged(swichSkinInfection)
                case "Acne":
                    swichAcne.setOn(true, animated: false)
                    switchAcneValueChanged(swichAcne)
                case "Ichthyosis":
                    swichIchthyosis.setOn(true, animated: false)
                    switchIchthyosisValueChanged(swichIchthyosis)
                case "Heart Disease":
                    switchHeartDisease.setOn(true, animated: false)
                    switchHeartDiseaseValueChanged(switchHeartDisease)
                case "High Blood Pressure":
                    switchHighBloodPressure.setOn(true, animated: false)
                    switchHighBloodPressureValueChanged(switchHighBloodPressure)
                case "Diabetes":
                    switchDiabetes.setOn(true, animated: false)
                    switchDiabetesValueChanged(switchDiabetes)
                case "Alcohol":
                    switchAlcohol.setOn(true, animated: false)
                    switchAlcoholValueChanged(switchAlcohol)
                case "Prone to Faintness":
                    switchProneToFaintness.setOn(true, animated: false)
                    switchProneToFaintnessValueChanged(switchProneToFaintness)
                case "Epilepsy":
                    switchEpilepsy.setOn(true, animated: false)
                    switchEpilepsyValueChanged(switchEpilepsy)
                case "Auto-immunity":
                    switchAutoImmunity.setOn(true, animated: false)
                    switchAutoImmunityValueChanged(switchAutoImmunity)
                default:
                    break
                }
            }
            if !user.email.isEmpty {
                txtEmail.text = user.email
            }
            
        }
    }
    
    @IBAction func swichRashValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Rash") {
            self.arrIlness.remove("Rash")
        } else {
            self.arrIlness.insert("Rash")
        }
        print(self.arrIlness)
    }
    
    @IBAction func swichPregnantValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Pregnant") {
            self.arrIlness.remove("Pregnant")
        } else {
            self.arrIlness.insert("Pregnant")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchAidsValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Aids") {
            self.arrIlness.remove("Aids")
        } else {
            self.arrIlness.insert("Aids")
            
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchSkinInfectionValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Skin Infection") {
            self.arrIlness.remove("Skin Infection")
        } else {
            self.arrIlness.insert("Skin Infection")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchAcneValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Acne") {
            self.arrIlness.remove("Acne")
        } else {
            self.arrIlness.insert("Acne")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchIchthyosisValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Ichthyosis") {
            self.arrIlness.remove("Ichthyosis")
        } else {
            self.arrIlness.insert("Ichthyosis")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchHeartDiseaseValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Heart Disease") {
            self.arrIlness.remove("Heart Disease")
        } else {
            self.arrIlness.insert("Heart Disease")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchHighBloodPressureValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("High Blood Pressure") {
            self.arrIlness.remove("High Blood Pressure")
        } else {
            self.arrIlness.insert("High Blood Pressure")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchDiabetesValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Diabetes") {
            self.arrIlness.remove("Diabetes")
        } else {
            self.arrIlness.insert("Diabetes")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchAlcoholValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Alcohol") {
            self.arrIlness.remove("Alcohol")
        } else {
            self.arrIlness.insert("Alcohol")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchProneToFaintnessValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Prone to Faintness") {
            self.arrIlness.remove("Prone to Faintness")
        } else {
            self.arrIlness.insert("Prone to Faintness")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchEpilepsyValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Epilepsy") {
            self.arrIlness.remove("Epilepsy")
        } else {
            self.arrIlness.insert("Epilepsy")
        }
        print(self.arrIlness)
    }
    
    @IBAction func switchAutoImmunityValueChanged(_ sender: UISwitch) {
        if self.arrIlness.contains("Auto-immunity") {
            self.arrIlness.remove("Auto-immunity")
        } else {
            self.arrIlness.insert("Auto-immunity")
        }
        print(self.arrIlness)
    }
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        self.view.endEditing(true)
        
        if self.txtEmail.text?.isEmpty ?? true
        {
            self.view.makeToast("Please enter email address", duration: 3.0, position: .bottom, style: style)
        }
        else if isValidEmail(self.txtEmail.text ?? "") == false
        {
            self.view.makeToast("Please enter valid email address", duration: 3.0, position: .bottom, style: style)
        }
        else
        {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "SigninViewController") as! SigninViewController
            SharedData.shared.currentCustomer.illness = arrIlness.map({$0})
            SharedData.shared.currentCustomer.email = txtEmail.text ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension IllnessViewController {
    func designUI() {
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnSubmit.layer.borderColor = self.color
        self.btnSubmit.layer.borderWidth = 2.0
        
        self.txtEmail.layer.borderColor = borderColor
        self.txtEmail.layer.borderWidth = 0.5
        let paddingViewLocation = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: self.txtEmail.frame.height))
        self.txtEmail.leftView = paddingViewLocation
        self.txtEmail.leftViewMode = .always
        
        self.swichAcne.isOn = false
        self.swichRash.isOn = false
        self.switchAids.isOn = false
        self.swichPregnant.isOn = false
        self.swichSkinInfection.isOn = false
        self.swichIchthyosis.isOn = false
        self.switchHeartDisease.isOn = false
        self.switchHighBloodPressure.isOn = false
        self.switchDiabetes.isOn = false
        self.switchAlcohol.isOn = false
        self.switchProneToFaintness.isOn = false
        self.switchEpilepsy.isOn = false
        self.switchAutoImmunity.isOn = false
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackBtnClick)))
        
        self.view.isUserInteractionEnabled = true
        self.view.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleViewClick)))
    }
    
    @objc func handleViewClick() {
        DispatchQueue.main.async {
            self.view.endEditing(true)
        }
    }
    
    @objc func handleBackBtnClick() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
}
