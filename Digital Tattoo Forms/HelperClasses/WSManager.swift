

import Foundation
import Alamofire
import ObjectMapper
import SwiftyJSON

class WSManager {
    class func isConnectedToInternet() -> Bool {
        return NetworkReachabilityManager()!.isReachable
    }
    
    
    //BASE URL
    //https://digitaltattooforms.com/api/
    //MARK:- FETCH ARTIST LIST
    class func wsCallFetchArtistList(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/artist_list", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            print("error")
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    class func wsCallDeleteArtist(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String: AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/delete_artist", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    class func wsCallDeleteAccount(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String: AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/delete_admin", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    class func wsCallEditArtist(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String: AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/update_artist_name", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    // MARK: CREATE ADMIN
    class func wsCallAddAdminDetails(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/create_admin", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    
    // MARK: EDIT ADMIN DETAILS
    class func wsCallEditAdminDetailsNew(_ requestParams: [String: String], success:@escaping (_ response: [[String: AnyObject]])->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/edit_admin_detail", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response)
                        } else {
                            if let message = responseValue["msg"] as? String {
                                failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                            }
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    // MARK: EDIT ADMIN DETAILS
    class func wsCallEditAdminDetails(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/edit_admin", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    
    //MARK: UPDATE PLAN SELECTED
    class func wsCallAdminUpdatePlan(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/subcription_plan", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: VERIFY PASSCODE
    class func wsCallVerifyPasscode(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String: AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/check_admin_artist_passcode", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: FORGOT PASSWORD
    class func wsCallForgotPassword(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/admin_forgot_password", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: DAILY WAITING LIST
    class func wsCallDailyWaitingList(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/dailyWaitingList", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: EDIT DAILY WAITING LIST
    class func wsCallEditDailyWaitingList(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/editDailyWaitingList", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: OTHER SHOP LIST
    class func wsCallOtherShopList(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/otherShopList", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: CREATE OTHER SHOP LIST
    class func wsCallCreateOtherShopList(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/createOtherShop", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: OTHER DESCRIPTION
    class func wsCallOtherDescription(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/otherDescription", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: OTHER DESCRIPTION LIST
    class func wsCallOtherDescriptionList(_ requestParams: [String: AnyObject], success:@escaping (_ response: [[String: AnyObject]], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/otherDescriptionList", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let response = responseValue["data"] as? [[String: AnyObject]] {
                            success(response, "")
                        } else {
                            
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: CREATE DAILY WAITING LIST
    class func wsCallCreateDailyWaitingList(_ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/createDailyWaitingList", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: UPDATE ADMIN PASSCODE
    class func wsCallUpdatePasscode(_ url : String, _ requestParams: [String: AnyObject], success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/\(url)", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK: GET ADMIN SUBSCRIPTION
    class func wsCallGetSubscription(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String:AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/get_sub_status", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if responseValue["subscriptionDate"] as? String == "" {
                            success(responseValue, "")
                        }
                        else {
                            if let message = responseValue["msg"] as? String {
                                failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                            }
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    // MARK: CREATE ARTIST
    class func wsCallAddArtist(_ requestParams: [String: AnyObject], success:@escaping (_ response: [String: AnyObject], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/add_artist", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(responseValue, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    //MARK:- ADD NEW/ Edit Existing CUSTOMER
    class func wsCallAddEditCustomer(requestParams: [String: AnyObject],imageData: Data?,signatureData: Data?,gImage: Data?,isEdit: Bool = false ,success:@escaping (_ response: Bool, _ message: String?)->(),failure:@escaping (NSError)->()) {
        let url = isEdit ? "https://digitaltattooforms.com/api/apidata/edit_customer_detail" : "https://digitaltattooforms.com/api/apidata/createCustomers"
        print("dict \(requestParams)")
        
        AF.upload(multipartFormData: { multipartFormData in
            if let data = imageData {
                let sendImageDate = Date()
                let Formatter = DateFormatter()
                Formatter.dateFormat = "ddMMyyyy_hh_mm_ss"
                let stringFromDate = Formatter.string(from: sendImageDate)
                multipartFormData.append(data, withName: "idProofImage", fileName: stringFromDate + ".jpeg", mimeType: "image/jpeg")
            }
            for (key, value) in requestParams {
                multipartFormData.append("\(value)".data(using: String.Encoding.utf8)!, withName: key)
            }
            
            if let signData = signatureData {
                let sendImageDate = Date()
                let Formatter = DateFormatter()
                Formatter.dateFormat = "ddMMyyyy_hh_mm_ss"
                let stringFromDate = Formatter.string(from: sendImageDate)
                multipartFormData.append(signData, withName: "signatureImage", fileName: stringFromDate + ".jpeg", mimeType: "image/jpeg")
            }
            
            if let gImageData = gImage {
                let sendImageDate = Date()
                let Formatter = DateFormatter()
                Formatter.dateFormat = "ddMMyyyy_hh_mm_ss"
                let stringFromDate = Formatter.string(from: sendImageDate)
                multipartFormData.append(gImageData, withName: "gimage", fileName: stringFromDate + ".jpeg", mimeType: "image/jpeg")
            }
        }, to: url, method: .post).uploadProgress { progress in
            print(progress.fractionCompleted)
        }.responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        success(true, "")
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
    
    
    //MARK:- FETCH CUSTOMERS LIST
    class func wsCallFetchCustomersList(_ requestParams: [String: AnyObject], success:@escaping (_ response: [CustomerModel], _ message: String?)->(),failure:@escaping (NSError)->()) {
        AF.request("https://digitaltattooforms.com/api/apidata/customerDetailsByAdmin", method: .post, parameters: requestParams, encoding: URLEncoding.default, headers: nil).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let responseValue = value as? [String: AnyObject] {
                    print(responseValue)
                    if (responseValue["status"] as? String == "1") {
                        if let array = JSON(responseValue)["data"].array {
                            var ret = [CustomerModel]()
                            for element in array{
                                ret.append(CustomerModel.from(json: element))
                            }
                            success(ret, "")
                        }
                        else {
                            print("error")
                            success([], "")
                        }
                    } else {
                        if let message = responseValue["msg"] as? String {
                            failure(NSError.init(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message]))
                        }
                    }
                }
            case .failure(let error):
                failure(error as NSError)
            }
        }
    }
}
