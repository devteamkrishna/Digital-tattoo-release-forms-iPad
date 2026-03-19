//
//  AddWaitingListVC.swift
//  Digital Tattoo Forms
//
//  Created by krishna41 on 04/02/22.
//  Copyright © 2022 mac31. All rights reserved.
//

import UIKit
protocol AddWaitingListDelegate {
    func dismissVc()
    
}

class AddWaitingListVC: UIViewController {
    var addWaitingListDelegate: AddWaitingListDelegate?
    
    //MARK:-   <----------- VARIABLE DECLERATION  ------------>
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var piercingImage: UIImageView!
    @IBOutlet weak var tattooImage: UIImageView!
    @IBOutlet weak var crossBtn: UIButton!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var nameTxt: UITextField!
    @IBOutlet weak var descriptionTxt: UITextField!
    @IBOutlet weak var phoneTxt: UITextField!
    @IBOutlet weak var timeTxt: UITextField!
    @IBOutlet weak var tattooBtn: UIButton!
    @IBOutlet weak var piercingBtn: UIButton!
    var tattooValue =  ""
    var piercingValue =  ""
    
    //MARK:-   <---------- VIEWDIDLOAD ------------>
    override func viewDidLoad() {
        super.viewDidLoad()
        mainView.layer.cornerRadius = 15
        textFieldData()
        cancelBtn.layer.cornerRadius = 10
        cancelBtn.layer.borderWidth = 0.7
        cancelBtn.layer.borderColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
        saveBtn.layer.cornerRadius = 10
        saveBtn.layer.borderColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
    }
    
    func textFieldData(){
        nameTxt.layer.cornerRadius = 10
        nameTxt.layer.borderWidth = 0.5
        nameTxt.layer.borderColor =  UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
        descriptionTxt.layer.cornerRadius = 10
        descriptionTxt.layer.borderWidth = 0.5
        descriptionTxt.layer.borderColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
        phoneTxt.layer.cornerRadius = 10
        phoneTxt.layer.borderWidth = 0.5
        phoneTxt.layer.borderColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
        timeTxt.layer.cornerRadius = 10
        timeTxt.layer.borderWidth = 0.5
        timeTxt.layer.borderColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.5).cgColor
        let date = Date()
        let df = DateFormatter()
        df.dateFormat = "HH:mm"
        let dateString = df.string(from: date)
        timeTxt.text = dateString
    }
    //MARK:-   <----------- SAVE BUTTON ACTION  ------------>
    @IBAction func saveBtnAction(_ sender: UIButton) {
        if (nameTxt.text?.isEmpty ?? true) || (descriptionTxt.text?.isEmpty ?? true) || (phoneTxt.text?.isEmpty ?? true)
        {
            Helper.showOKAlert(onVC: self, title: "Alert", message: "All fields are mandatory")
        }
        else {
            if tattooBtn.isSelected == true{
                self.createDailyWaitingList(name: nameTxt.text ?? "", tattoo: "Yes", piercing: self.piercingValue, description: descriptionTxt.text ?? "", phone: phoneTxt.text ?? "", time: timeTxt.text ?? "", createdDate: Date().string(format: "yyyy-MM-dd"))
            }else{
                self.createDailyWaitingList(name: nameTxt.text ?? "", tattoo: self.tattooValue, piercing: self.piercingValue, description: descriptionTxt.text ?? "", phone: phoneTxt.text ?? "", time: timeTxt.text ?? "", createdDate: Date().string(format: "yyyy-MM-dd"))
            }
            
            
        }
    }
    //MARK:-   <----------- CANCEL BUTTON ACTION  ------------>
    @IBAction func cncelBtnAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func crossBtnAction(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    //MARK:-   <----------- PIERCING BUTTON ACTION  ------------>
    @IBAction func piercingBtnAction(_ sender: UIButton) {
        if sender.isSelected
        {
            sender.isSelected = false
            piercingValue = "NO"
            tattooImage.image = UIImage(named: "tattoo-unselect")
        }
        else {
            tattooValue = "NO"
            tattooBtn.isSelected = false
            tattooImage.image = UIImage(named: "tattoo-unselect")
            sender.isSelected = true
            piercingValue = "Yes"
            piercingImage.image = UIImage(named: "piercing-select")
        }
    }
    //MARK:-   <----------- TATTOO BUTTON ACTION  ------------>
    @IBAction func tattooBtnAction(_ sender: UIButton) {
        if sender.isSelected
        {
            sender.isSelected = false
            tattooValue = "NO"
            piercingImage.image = UIImage(named: "piercing-unselect")
            
        }
        else {
            piercingValue = "NO"
            piercingBtn.isSelected = false
            piercingImage.image = UIImage(named: "piercing-unselect")
            
            sender.isSelected = true
            tattooValue = "Yes"
            
            tattooImage.image = UIImage(named: "tattoo-select")
            
        }
    }
    
    //MARK:- <----------  CREATE DAILY WAITING LIST API IMPLEMENTATION  ---------->
    func createDailyWaitingList(name:String,tattoo:String,piercing:String,description: String
                                ,phone:String,time:String,createdDate:String){
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["name" : name as AnyObject, "tattoo" : tattoo as AnyObject,"piercing":piercing  as AnyObject,"description":description  as AnyObject,"phone":phone  as AnyObject,"time":time  as AnyObject,"createdDate":createdDate as AnyObject, "admin_id": adminId  as AnyObject]
            
            WSManager.wsCallCreateDailyWaitingList(params, success: { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.addWaitingListDelegate?.dismissVc()
                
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
//MARK:- <-------------- CURRENT DATE METHOD ------------------>
extension Date {
    func string(format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
}
