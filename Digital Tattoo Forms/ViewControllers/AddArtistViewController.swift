import UIKit
import Toast_Swift

class AddArtistCell: UITableViewCell {
    @IBOutlet weak var lineView: UIView!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var btnAdd: UIButton!
}

class AddArtistViewController: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    var style = ToastStyle()
    let borderColor1 = UIColor.init(red: 62/255.0, green: 70/255.0, blue: 86/255.0, alpha: 1).cgColor
    var color = UIColor.init(red: 190, green: 186, blue: 194, alpha: 1).cgColor
    let bordercolor = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    var arrIndex = [0]
    var arrArtistName = [String]()
    var artistName = ""
    var isSubmitClicked = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
    }
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        let cell = tableView.cellForRow(at: NSIndexPath(row: self.arrIndex.count - 1, section: 0) as IndexPath) as! AddArtistCell
        
        if cell.txtName.text?.isEmpty ?? true {
            self.view.makeToast("Please enter Artist Name.", duration: 3.0, position: .bottom, style: self.style)
        }
        else {
            self.isSubmitClicked = true
            self.addNewArtist()
        }
    }
    
    @IBAction func handlePlusclick(_ sender: UIButton) {
        let cell = tableView.cellForRow(at: NSIndexPath(row: sender.tag, section: 0) as IndexPath) as! AddArtistCell
        
        if cell.txtName.text?.isEmpty ?? true {
            self.view.makeToast("Please enter Artist Name.", duration: 3.0, position: .bottom, style: self.style)
        }
        else {
            self.isSubmitClicked = false
            self.addNewArtist()
            self.arrIndex.append(1)
            self.tableView.reloadData()
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField, reason: UITextField.DidEndEditingReason) {
        let cell = tableView.cellForRow(at: NSIndexPath(row: textField.tag, section: 0) as IndexPath) as! AddArtistCell
        print(cell.txtName.text ?? "")
        self.arrArtistName.append(cell.txtName.text ?? "")
    }
}

// MARK: - UITABLEVIEW METHODS
extension AddArtistViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.arrIndex.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AddArtistCell", for: indexPath) as! AddArtistCell
        
        let lastCell = self.arrIndex.count - 1
        let paddingViewNameOne = UIView.init(frame: CGRect.init(x: 0, y: 0, width: 32, height: cell.txtName.frame.height))
        
        cell.viewMain.layer.borderColor = self.borderColor1
        cell.viewMain.layer.borderWidth = 0.5
        
        cell.txtName.leftView = paddingViewNameOne
        cell.txtName.leftViewMode = .always
        cell.txtName.tag = indexPath.row
        cell.btnAdd.tag = indexPath.row
        cell.btnAdd.addTarget(self, action: #selector(handlePlusclick(_:)), for: .touchUpInside)
        
        if indexPath.row == lastCell {
            cell.btnAdd.isHidden = false
            cell.lineView.isHidden = false
        }
        else {
            cell.btnAdd.isHidden = true
            cell.lineView.isHidden = true
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}


extension AddArtistViewController {
    func designUI() {
        self.btnSubmit.layer.cornerRadius = 4.0
        self.btnSubmit.layer.borderColor = self.bordercolor
        self.btnSubmit.layer.borderWidth = 2.0
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
        
        self.style.messageColor = UIColor.white
        self.style.messageFont = UIFont.init(name: "Poppins-Medium", size: 25) ?? UIFont.systemFont(ofSize: 25)
        
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func editClicked(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "EditArtistViewController") as! EditArtistViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK:- API CALL
extension AddArtistViewController {
    func addNewArtist() {
        if WSManager.isConnectedToInternet() {
            self.navigationController?.view.makeToastActivity(.center)
            var params = [String: AnyObject]()
            for _ in 0..<arrIndex.count {
                if let cell = tableView.cellForRow(at: NSIndexPath(row: arrIndex.count - 1, section: 0) as IndexPath) as? AddArtistCell {
                    print(cell.txtName.text ?? "")
                    
                    params = ["adminid": UserDefaults.standard.integer(forKey: "adminId") as AnyObject, "artistName[]": cell.txtName.text as AnyObject]
                }
            }
            
            print(params)
            WSManager.wsCallAddArtist(params, success: { (response, message) in
                print(response)
                self.navigationController?.view.hideToastActivity()
                if self.isSubmitClicked == true {
                    Helper.showOKAlertWithCompletion(onVC: self, title: "Alert", message: "Artist added successfully", btnOkTitle: "OK") {
                        self.navigationController?.popViewController(animated: true)
                    }
                } else {
                    
                }
                //self.view.makeToast("Artist added successfully", duration: 3.0, position: .bottom, style: self.style)
            }) { (error) in
                self.navigationController?.view.hideToastActivity()
                print(error.localizedDescription)
            }
        } else {
            self.view.makeToast("No Internet Connection.", duration: 3.0, position: .bottom, style: self.style)
        }
    }
}
