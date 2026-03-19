import Foundation
import SwiftyJSON

class UserDefaultsData: NSObject
{
    enum Keys: String
    {
        case user = "UserJson"
    }
    
    static func saveJSON(json: JSON, key:Keys)
    {
        if let jsonString = json.rawString()
        {
            UserDefaults.standard.setValue(jsonString, forKey: key.rawValue)
        }
    }
    
   static func getJSON(_ key: Keys)-> JSON?
    {
        var ret = ""
        if let result = UserDefaults.standard.string(forKey: key.rawValue) {
            ret = result
        }
        if ret != "" {
            if let json = ret.data(using: String.Encoding.utf8, allowLossyConversion: false) {
                do {
                    return try JSON(data: json)
                } catch {
                    return nil
                }
            } else {
                return nil
            }
        } else {
            return nil
        }
    }
    
    static func removeObject(_ key: Keys)
    {
        UserDefaults.standard.removeObject(forKey: key.rawValue)
    }
    
    static func resetDefaults()
    {
        let defaults = UserDefaults.standard
        let dictionary = defaults.dictionaryRepresentation()
        dictionary.keys.forEach { key in
            defaults.removeObject(forKey: key)
        }
        UserDefaults.standard.synchronize()
    }
}
