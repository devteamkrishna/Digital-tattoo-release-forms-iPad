//
//  ClientListViewController.swift
//  Digital Tattoo Forms
//
//  Created by Lalit on 03/09/20.
//  Copyright © 2020 mac31. All rights reserved.
//

import UIKit

class ClientListCell: UITableViewCell {
    
    @IBOutlet weak var lblPhoneNumber: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var viewInsideCell: UIView!
}

class ClientListViewController: UIViewController {
    
    
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var viewContainsTextField: UIView!
    
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var searchTextField: UITextField!
    var isFromHome = false
    var originalList = [CustomerModel]()
    var list = [CustomerModel]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        searchTextField.addTarget(self, action: #selector(textDidChange(_:)), for: .editingChanged)
        self.designUI()
    }
    
    @objc func textDidChange(_ tf: UITextField){
        filter(text: tf.text ?? "")
    }
    
    func filter(text: String){
        list.removeAll()
        if text.isEmpty{
            list.append(contentsOf: originalList)
            tableView.reloadData()
            return
        }
        for item in originalList{
            if item.name.lowercased().contains(text.lowercased()){
                list.append(item)
            }
        }
        tableView.reloadData()
    }
}


extension ClientListViewController {
    func designUI() {
        self.fetchClientList()
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        self.viewContainsTextField.layer.cornerRadius = self.viewContainsTextField.frame.height / 2
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}


extension ClientListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ClientListCell", for: indexPath) as! ClientListCell
        cell.viewInsideCell.layer.cornerRadius = 8
        cell.viewInsideCell.layer.borderColor = UIColor.darkGray.cgColor
        cell.viewInsideCell.layer.borderWidth = 1.0
        let dict = self.list[indexPath.row]
        cell.lblName.text = dict.name
        cell.lblPhoneNumber.text = dict.phone
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 68
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isFromHome {
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ServiceDetailsViewController") as! ServiceDetailsViewController
            SharedData.shared.currentCustomerOperation = .edit
            SharedData.shared.currentCustomer = list[indexPath.row]
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let vc = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ClientDetailsViewController") as! ClientDetailsViewController
            vc.model = self.list[indexPath.row]
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}


//MARK:- API CALL
extension ClientListViewController {
    func fetchClientList() {
        let adminId = UserDefaults.standard.integer(forKey: "adminId")
        print(adminId)
        if WSManager.isConnectedToInternet() && adminId != 0 {
            let params: [String: AnyObject] = ["adminid": adminId as AnyObject]
            self.navigationController?.view.makeToastActivity(.center)
            
            WSManager.wsCallFetchCustomersList(params, success: { (response, message) in
                print("List count: \(response.count)")
                self.navigationController?.view.hideToastActivity()
                self.originalList = response
                self.list = response
                self.tableView.reloadData()
            }) { (error) in
                self.navigationController?.view.hideToastActivity()
                Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "No client available", btnOkTitle: "OK") {
                    
                }
            }
        } else {
            Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Check Internet connection", btnOkTitle: "OK") {
                
            }
        }
    }
}
