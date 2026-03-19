import UIKit

class UpgradePlanViewController: UIViewController {

    
    @IBOutlet weak var btnUpgradePlan: UIButton!
    @IBOutlet weak var imgBack: UIImageView!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var lblFree: UILabel!
    
    let color = UIColor.init(red: 169/255.0, green: 173/255.0, blue: 249/255.0, alpha: 1).cgColor
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.designUI()
    }
    
    

    @IBAction func btnUpgradePlanClicked(_ sender: UIButton) {
    }
    
}

extension UpgradePlanViewController {
    func designUI() {
        
        let freeStr = "Free Trial"
        let attributedString = NSMutableAttributedString.init(string: freeStr)
        attributedString.addAttributes([NSAttributedString.Key.foregroundColor: UIColor.lightGray], range: _NSRange.init(location: 0, length: 4))
        self.lblFree.attributedText = attributedString
        
        self.viewMain.layer.borderColor = color
        self.viewMain.layer.borderWidth = 0.5
        self.btnUpgradePlan.layer.borderColor = self.color
        self.btnUpgradePlan.layer.cornerRadius = 4
        self.btnUpgradePlan.layer.borderWidth = 2.0
        self.imgBack.isUserInteractionEnabled = true
        self.imgBack.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(handleBackClick)))
    }
    
    @objc func handleBackClick() {
        self.navigationController?.popViewController(animated: true)
    }
}
