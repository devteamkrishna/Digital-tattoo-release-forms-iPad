//
//  WaitingListViewController.swift
//  Digital Tattoo Forms
//
//  Created by krishna41 on 17/01/22.
//  Copyright © 2022 mac31. All rights reserved.
//

import UIKit

class WaitingListCell: UITableViewCell {
    //MARK:- CELL OUTLETS
    @IBOutlet weak var userNameTxt: UILabel!
    @IBOutlet weak var tattooBtn: UIButton!
    @IBOutlet weak var piercingBtn: UIButton!
    @IBOutlet weak var descriptionLbl: UILabel!
    @IBOutlet weak var phoneLbl: UILabel!
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var staffEditBtn: UIButton!
    
}

class WaitingListViewController: UIViewController, updateTextFieldNameDelegate,UITextViewDelegate, UITextFieldDelegate,AddWaitingListDelegate {
    func dismissVc() {
        DispatchQueue.main.async {
            self.DailyWaitingList()
            self.dismiss(animated: true, completion: nil)
        }
        
    }
    
    
    //MARK:- OUTLETS
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var upperTextView: UITextView!
    @IBOutlet weak var addButton: UIButton!
    
    //MARK:- VARIABLE DECLARATION
    var pwdStr = ""
    var isChek = false
    var waitingList = [[String: AnyObject]]()
    var shopList = [[String: AnyObject]]()
    var descriptionList = [[String: AnyObject]]()
    var originalResponse = [[String: AnyObject]]()
    var artist_id = [String]()
    var called = [String]()
    var waiting_id = [String]()
    var dateTextField = UITextField()
    var phnTextField = UITextField()
    var tattooButton = UIButton()
    var piercingButton = UIButton()
    var tattooValue =  ""
    var piercingValue =  ""
    var userData = [String: String]()
    let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
    
    //MARK:- VIEW DID LOAD METHOD
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
        addWaitingListObj()
        DailyWaitingList()
        otherShopList()
        otherDescriptionList()
    }
    
    func addWaitingListObj() {
        let vc = AddWaitingListVC()
        vc.addWaitingListDelegate = self
        
    }
    
    func updateText(textStr: String) {
        pwdStr = textStr
        
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.editBtn.setTitle("Save", for: UIControl.State())
            self.textView.isUserInteractionEnabled = true
            self.upperTextView.isUserInteractionEnabled = true
            
        }
    }
    
    //MARK:- <--------- EDIT BUTTON ACTION ---------->
    @IBAction func editBtnAction(_ sender: UIButton) {
        if editBtn.currentTitle == "Edit" {
            let adminId = UserDefaults.standard.integer(forKey: "adminId")
            print(adminId)
            if adminId != 0 {
                let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "PasscodeViewController") as! PasscodeViewController
                vc.isFrom = .waitingList
                vc.textDelegate = self
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
        else
        {
            createOtherShop()
            createOtherDescriptionList()
        }
    }
    
    @IBAction func staffEditBtnAction(_ sender: UIButton) {
        let dict = self.waitingList[sender.tag]
        
        if sender.isSelected {
            EditDailyWaitingList(dict["id"] as? String ?? "", artistId: dict["artist_id"] as? String ?? "", calledValue: "NO")
        }
        else {
            EditDailyWaitingList(dict["id"] as? String ?? "", artistId: dict["artist_id"] as? String ?? "", calledValue: "Yes")
        }
    }
    //MARK:- Add Button Action
    @IBAction func addBtnAction(_ sender: UIButton) {
        let vc = storyBoard.instantiateViewController(withIdentifier: "AddWaitingListVC") as! AddWaitingListVC
        vc.modalPresentationStyle = .overFullScreen
        vc.addWaitingListDelegate = self
        self.present(vc, animated: true, completion: nil)
    }
    
    //MARK:- <----------   DAILY WAITING LIST API IMPLEMENTATION  ---------->
    func DailyWaitingList()  {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["createdDate" : Date().string(format: "yyyy-MM-dd") as AnyObject,"admin_id": adminId  as AnyObject]
            
            WSManager.wsCallDailyWaitingList(params) { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.waitingList = response
                for i in 0..<self.waitingList.count {
                    let dict = self.waitingList[i]
                    if let id = dict["artist_id"] as? String{
                        print("id \(id)")
                        self.artist_id.append("\(id)")
                    }
                    if let waitingId = dict["id"] as? String {
                        print(waitingId)
                        self.waiting_id.append(waitingId)
                    }
                    if let calledData = dict["called"] as? String  {
                        print(calledData)
                        self.called.append(calledData)
                    }
                }
                self.tableView.reloadData()
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
    
    //MARK:- <----------   OTHER DESCRIPTION LIST API IMPLEMENTATION  ---------->
    func otherDescriptionList() {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["admin_id" :adminId as AnyObject ]
            
            WSManager.wsCallOtherDescriptionList(params) { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.descriptionList = response
                for i in 0..<self.descriptionList.count {
                    let dict = self.descriptionList[i]
                    if let description = dict["description"] as? String  {
                        print(description)
                        self.upperTextView.text = description
                    }
                }
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
    //MARK:- <----------   CREATE OTHER DESCRIPTION LIST API IMPLEMENTATION  ---------->
    func createOtherDescriptionList() {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["admin_id" : adminId as AnyObject, "description" : upperTextView.text as AnyObject]
            
            WSManager.wsCallOtherDescription(params, success: { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.pwdStr = ""
                self.editBtn.setTitle("Edit", for: .normal)
                self.upperTextView.isUserInteractionEnabled = false
                self.tableView.reloadData()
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
    
    //MARK:- <----------   OTHER SHOP LIST API IMPLEMENTATION  ---------->
    func otherShopList()  {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["admin_id" :adminId as AnyObject ]
            
            WSManager.wsCallOtherShopList(params) { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.shopList = response
                for i in 0..<self.shopList.count {
                    let dict = self.shopList[i]
                    if let description = dict["description"] as? String  {
                        print(description)
                        self.textView.text = description
                    }
                }
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
    
    //MARK:- <--------  EDIT DAILY WAITING API IMPLEMENTATION  ---------->
    func EditDailyWaitingList(_ waitingId: String, artistId: String, calledValue: String)  {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        print(calledValue)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["waiting_id" : waitingId as AnyObject, "artist_id" : artistId as AnyObject, "called" : calledValue as AnyObject]
            
            WSManager.wsCallEditDailyWaitingList(params, success: { (response, message) in
                self.DailyWaitingList()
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
    //MARK:- <----------   CREATE OTHER SHOP API IMPLEMENTATION  ---------->
    func createOtherShop() {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["admin_id" : adminId as AnyObject, "description" : textView.text as AnyObject]
            
            WSManager.wsCallCreateOtherShopList(params, success: { (response, message) in
                self.navigationController?.view.hideToastActivity()
                self.pwdStr = ""
                self.editBtn.setTitle("Edit", for: .normal)
                self.textView.isUserInteractionEnabled = false
                self.tableView.reloadData()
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
//MARK:- <-------------- TABLE VIEW DELEGATE METHOD ------------------>
extension WaitingListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return waitingList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "WaitingListCell", for: indexPath) as! WaitingListCell
        
        let piercing  = waitingList[indexPath.row]["piercing"] as? String ?? ""
        let tattoo  = waitingList[indexPath.row]["tattoo"] as? String ?? ""
        let called = waitingList[indexPath.row]["called"] as? String ?? ""
        
        cell.tattooBtn.tag = indexPath.row
        cell.piercingBtn.tag = indexPath.row
        cell.staffEditBtn.tag = indexPath.row
        
        cell.staffEditBtn.addTarget(self, action: #selector(staffEditBtnAction(_:)), for: .touchUpInside)
        cell.userNameTxt.text = waitingList[indexPath.row]["name"] as? String ?? ""
        cell.descriptionLbl.text = waitingList[indexPath.row]["description"] as? String ?? ""
        cell.phoneLbl.text = waitingList[indexPath.row]["phone"] as? String ?? ""
        cell.timeLbl.text = waitingList[indexPath.row]["time"] as? String ?? ""
        
        cell.staffEditBtn.isHidden = pwdStr == "" ? true : false
        cell.staffEditBtn.isSelected = called == "Yes" ? true : false
        cell.tattooBtn.isSelected = tattoo == "Yes" ? true : false
        cell.piercingBtn.isSelected = piercing == "Yes" ? true : false
        
        return cell
    }
}


extension WaitingListViewController {
    func designUI() {
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}

