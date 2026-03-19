import UIKit

class ArtistListCell: UITableViewCell {
    
    @IBOutlet weak var lblArtistName: UILabel!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var btnDelete: UIButton!
}

class EditArtistViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var imgBackToHome: UIImageView!
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    var response = [[String: AnyObject]]()
    var originalResponse = [[String: AnyObject]]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        imgBackToHome.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        txtSearch.addTarget(self, action: #selector(textDidChange(_:)), for: .editingChanged)
        self.navigationController?.view.makeToastActivity(.center)
        fetchArtist()
    }

    @objc func textDidChange(_ textField: UITextField) {
        filter(text: textField.text ?? "")
    }
    
    func filter(text: String) {
        response.removeAll()
        
        if text.isEmpty {
            response.append(contentsOf: originalResponse)
            tableView.reloadData()
            return
        }
    
        for item in originalResponse {
            let artistName = item["artistName"] as? String ?? ""
            
            if artistName.lowercased().contains(text.lowercased()) {
                response.append(item)
            }
        }
    
        tableView.reloadData()
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}

// MARK: - UIBUTTON ACTIONS
extension EditArtistViewController {
    @IBAction func editClicked(_ sender: UIButton) {
        let dict = response[sender.tag]
        
        let alertController = UIAlertController(title: "Edit Artist", message: "Please enter tattoo artist name", preferredStyle: .alert)

        alertController.addTextField { (textField : UITextField!) -> Void in
            textField.placeholder = dict["artistName"] as? String ?? ""
        }

        let saveAction = UIAlertAction(title: "Save", style: .default, handler: { alert -> Void in
            let firstTextField = alertController.textFields![0] as UITextField
            
            if firstTextField.text?.trimmingCharacters(in: .whitespaces) != "" {
                firstTextField.resignFirstResponder()
                self.navigationController?.view.makeToastActivity(.center)
                self.editArtistName(dict["tattooArtistId"] as? String ?? "", firstTextField.text ?? "")
            }
        })

        let cancelAction = UIAlertAction(title: "Cancel", style: .default, handler: nil)

        alertController.addAction(saveAction)
        alertController.addAction(cancelAction)

        alertController.view.tintColor = UIColor.black
        alertController.view.setNeedsLayout()
        
        self.present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func deleteClicked(_ sender: UIButton) {
        Helper.showOKCancelAlertWithCompletion(onVC: self, title: "Delete Artist", message: "Are you sure you want to delete this tattoo artist?", btnOkTitle: "Yes", btnCancelTitle: "No", onOk: {
            let dict = self.response[sender.tag]
            self.navigationController?.view.makeToastActivity(.center)
            self.deleteArtist(dict["tattooArtistId"] as? String ?? "")
        })
    }
}

// MARK: - UITABLEVIEW METHODS
extension EditArtistViewController: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {        return response.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ArtistListCell") as! ArtistListCell
        
        let dict = response[indexPath.row]
        
        cell.lblArtistName.text = dict["artistName"] as? String ?? ""
        
        cell.btnEdit.layer.cornerRadius = 4
        cell.btnEdit.layer.borderWidth = 2.0
        cell.btnEdit.layer.borderColor = color
        
        cell.btnDelete.layer.cornerRadius = 4
        cell.btnDelete.layer.borderWidth = 2.0
        cell.btnDelete.layer.borderColor = color
        
        cell.btnEdit.tag = indexPath.row
        cell.btnDelete.tag = indexPath.row
        
        cell.btnEdit.addTarget(self, action: #selector(editClicked(_:)), for: .touchUpInside)
        cell.btnDelete.addTarget(self, action: #selector(deleteClicked(_:)), for: .touchUpInside)
        
        return cell
    }
}

// MARK: - API CALL
extension EditArtistViewController {
    func fetchArtist() {
        if WSManager.isConnectedToInternet() {
            self.navigationController?.view.makeToastActivity(.center)
            let params: [String: AnyObject] = ["adminid": UserDefaults.standard.integer(forKey: "adminId") as AnyObject]
            print(params)
            
            WSManager.wsCallFetchArtistList(params) { (response, message) in
                self.navigationController?.view.hideToastActivity()
                
                self.originalResponse = response
                self.response = response
                self.tableView.reloadData()
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
    
    func deleteArtist(_ artistId: String) {
        if WSManager.isConnectedToInternet() {
            let params: [String: AnyObject] = ["id": artistId as AnyObject]
            WSManager.wsCallDeleteArtist(params) { response, message in
                self.fetchArtist()
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }

        }
    }
    
    func editArtistName(_ artistId: String, _ artistName: String) {
        if WSManager.isConnectedToInternet() {
            let params: [String: AnyObject] = ["id": artistId as AnyObject,
                                               "artistName": artistName as AnyObject]
            WSManager.wsCallEditArtist(params) { response, message in
                self.fetchArtist()
            } failure: { error in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        }
    }
}
