import Foundation
import UIKit

func getHTML(data: CustomerModel?) -> String
{
    let businessModel = (UserModel().getUserData() ?? UserModel())
    guard let data = data else { return "" }
    
    var clientIdUrl = ""
    var clientSignatureUrl = ""
    var hearAboutUsVal = ["a":"", "b":"", "c":"", "d":"", "e":"", "f":"", "g":"", "h":"", "i":"", "j":"", "k":""]
    
    if let clientId = data.idImage?.jpegData(compressionQuality: 0.3)?.base64EncodedString() {
        clientIdUrl = "data:application/jpg;base64," + clientId
    }
    
    if let clientSignature = data.sigImage?.jpegData(compressionQuality: 0.3)?.base64EncodedString() {
        clientSignatureUrl = "data:application/jpg;base64," + clientSignature
    }
    
    if !data.idProofImage.isEmpty && clientIdUrl.isEmpty {
        clientIdUrl = data.idProofImage
    }
    
    if !data.signatureImage.isEmpty && clientSignatureUrl.isEmpty {
        clientSignatureUrl = data.signatureImage
    }
    
    var othersValue = ""
    var referredByShop = ""
    
    if data.hearAboutUs == "Google" {
        hearAboutUsVal.updateValue("checked", forKey: "a")
    }
    else if data.hearAboutUs == "Bing" {
        hearAboutUsVal.updateValue("checked", forKey: "b")
    }
    else if data.hearAboutUs == "Yelp" {
        hearAboutUsVal.updateValue("checked", forKey: "c")
    }
    if data.hearAboutUs == "Facebook" {
        hearAboutUsVal.updateValue("checked", forKey: "d")
    }
    else if data.hearAboutUs == "Instagram" {
        hearAboutUsVal.updateValue("checked", forKey: "e")
    }
    else if data.hearAboutUs == "Friend" {
        hearAboutUsVal.updateValue("checked", forKey: "f")
    }
    else if data.hearAboutUs == "Return" {
        hearAboutUsVal.updateValue("checked", forKey: "g")
    }
    else if data.hearAboutUs == "Walking By" {
        hearAboutUsVal.updateValue("checked", forKey: "h")
    }
    else if data.hearAboutUs.contains("Referred by another shop ") {
        hearAboutUsVal.updateValue("checked", forKey: "i")
        referredByShop = data.hearAboutUs.replacingOccurrences(of: "Referred by another shop ", with: "")
    }
    else if data.hearAboutUs == "Other Internet" {
        hearAboutUsVal.updateValue("checked", forKey: "j")
    }
    else if data.hearAboutUs.contains("Other") {
        hearAboutUsVal.updateValue("checked", forKey: "k")
        othersValue = data.hearAboutUs.replacingOccurrences(of: "Other ", with: "")
    }
    
    return """
    <!DOCTYPE html>
    <html lang="en" xmlns="http://www.w3.org/1999/xhtml" xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office">

    <head>
        <meta charset="utf-8"> <!-- utf-8 works for most cases -->
        <meta name="viewport" content="width=device-width"> <!-- Forcing initial-scale shouldn't be necessary -->
        <meta http-equiv="X-UA-Compatible" content="IE=edge"> <!-- Use the latest (edge) version of IE rendering engine -->
        <meta name="x-apple-disable-message-reformatting"> <!-- Disable auto-scale in iOS 10 Mail entirely -->
        <title>Email</title>
        <link rel="preconnect" href="https://fonts.gstatic.com">
        <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet">

        <!-- Progressive Enhancements : BEGIN -->
        <style>
            .bg_white {
                background: #ffffff;
            }

            h1,
            h2,
            h3,
            h4,
            h5,
            h6 {
                font-family: 'Roboto', sans-serif;
                color: #000000;
                margin: 0;
                font-weight: 400;
                line-height: normal;
            }

            body {
                font-family: 'Roboto', sans-serif;
                font-weight: 400;
                font-size: 18px;
                line-height: 1.8;
                color: #000;
            }

            p {
                margin: 0;
                line-height: 1.5;
            }

            a {
                color: inherit;
                text-decoration: none;
            }
        </style>


    </head>

    <body style="margin: 0; padding: 0 !important; mso-line-height-rule: exactly; background-color: #FFFFFF;">
        <center style="width: 100%; background-color: #f2f2f2;">
            <div style="width: 640px; margin: 0 auto;padding:15px;" class="email-container bg_white">
                <!-- BEGIN BODY -->
                <table align="center" role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="margin: auto;">
                    <tr>
                        <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
                            <tr style="vertical-align: top">
                                <td width="50%" style="padding:15px;">
                                    <p>\(businessModel.shopName)</p>
                                    <p>\(businessModel.shopAddress)</p>
                                    <p><b>PROCEDURE LIABILITY RELEASE FORM</b>
                                    </p>
                                </td>
                                <td width="50%" style="padding:15px;">
                                    <p>\(businessModel.email)</p>
                                    <p>Business Email:</p>
                                    <p>\(businessModel.phoneNumber)</p>
                                </td>
                            </tr>
                            <tr>
                                <td width="50%" style="padding:15px;">
                                    <img src="\(clientIdUrl)" alt="img" width="100%" style="height:190.75px;display: block;" />
                                    <p style="text-align: center;padding-top:5px;">Client ID</p>
                                </td>
                                <td width="50%" style="padding:15px;">
                                    <div style="border: 1px solid #131313;">
                                        <img src="\(clientSignatureUrl)" alt="img" width="100%" style="height:190.75px;display: block;" />
                                    </div>
                                    <p style="text-align: center;padding-top:5px;">Client Signature</p>
                                </td>
                            </tr>
                        </table>
                    </tr><!-- end tr -->
                    <tr>
                        <td>
                            <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td colspan="2" style="padding:15px;">
                                        <h2 style="margin-top:30px;border-bottom: 2px solid #c2c2c2;text-align: center;font-weight: 500;">STUDIO</h2>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="50%" style="padding: 0 15px;">
                                        <p><span style="font-weight:bold">Date:</span> <span>\(Helper.currentDate())</span></p>
                                        <p><span style="font-weight:bold">Artist Name:</span> <span>\(data.tattooArtistName)</span></p>
                                        <p><span style="font-weight:bold">Tattoo Description:</span> <span>\(data.tattooDescription)</span></p>
                                    </td>
                                    <td width="50%" style="padding:0 15px;">
                                        <p><span style="font-weight:bold">Location:</span> <span>\(data.location)</span></p>
                                        <p><span style="font-weight:bold">Price:</span> <span>$\(data.price)</span></p>
                                        <p><span style="font-weight:bold">Estimated Hours:</span> <span>\(data.hours)</span></p>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr><!-- end tr -->
                    <tr>
                        <td>
                            <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td colspan="2" style="padding:15px;">
                                        <h2 style="margin-top:30px;border-bottom: 2px solid #c2c2c2;text-align: center;font-weight: 500;">CLIENT</h2>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="50%" style="padding: 0 15px;">
                                        <p><span style="font-weight:bold">Name:</span> <span>\(data.name)</span></p>
                                        <p><span style="font-weight:bold">Date of Birth:</span> <span>\(data.dob)</span></p>
                                        <p><span style="font-weight:bold">Gender:</span> <span>\(data.gender)</span></p>
                                    </td>
                                    <td width="50%" style="padding:0 15px;">
                                        <p><span style="font-weight:bold">Address:</span> <span>\(data.address)</span></p>
                                        <p><span style="font-weight:bold">Email:</span> <span>\(data.email)</span></p>
                                        <p><span style="font-weight:bold">Phone Number:</span> <span>\(data.phone)</span></p>
                                    </td>
                                </tr>
                            <tr style="vertical-align: top">
                                <td style="padding: 0 15px;"  colspan="2" >
                                   <h4 style="margin-top: 15px;"><b>How did you hear about us?</b></h4>
                                    <label for="a">Google</label>
                                    <input type="checkbox" id="a" name="a" value="" \(hearAboutUsVal["a"] ?? "")>
                                    <label for="b">Bing</label>
                                    <input type="checkbox" id="b" name="b" value="" \(hearAboutUsVal["b"] ?? "")>
                                    <label for="c">Yelp</label>
                                    <input type="checkbox" id="c" name="c" value="" \(hearAboutUsVal["c"] ?? "")>
                                    <label for="d">Facebook</label>
                                    <input type="checkbox" id="d" name="d" value="" \(hearAboutUsVal["d"] ?? "")>
                                    <label for="e">Instagram</label>
                                    <input type="checkbox" id="e" name="e" value="" \(hearAboutUsVal["e"] ?? "")>
                                    <label for="f">Friend</label>
                                    <input type="checkbox" id="f" name="f" value="" \(hearAboutUsVal["f"] ?? "")>
                                    <label for="g">Return</label>
                                    <input type="checkbox" id="g" name="g" value="" \(hearAboutUsVal["g"] ?? "")>
                                    <label for="h">Walking By</label>
                                    <input type="checkbox" id="h" name="h" value="" \(hearAboutUsVal["h"] ?? "")>
                                    <label for="i">Referred by another shop \(referredByShop)</label>
                                    <input type="checkbox" id="i" name="i" value="" \(hearAboutUsVal["i"] ?? "")>
                                    <label for="j">Other Internet</label>
                                    <input type="checkbox" id="j" name="j" value="" \(hearAboutUsVal["j"] ?? "")>
                                    <label for="k">Other \(othersValue)</label>
                                    <input type="checkbox" id="k" name="k" value="" \(hearAboutUsVal["k"] ?? "")>
                                </td>
                            </tr>
                            </table>
                        </td>
                    </tr><!-- end tr -->
                    <div style="page-break-before:always">&nbsp;</div>
                    <tr>
                        <td>
                            <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td colspan="3" style="padding:15px;">
                                        <h2 style="margin-top:0px;border-bottom: 2px solid #c2c2c2;text-align: center;font-weight: 500;">CLIENT'S HEALTH</h2>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="33.33%" style="padding: 0 15px;">
                                        <p><span style="font-weight:bold">Rash:</span> <span>\(data.illness.contains("Rash") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Pregnant:</span> <span>\(data.illness.contains("Pregnant") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Aids:</span> <span>\(data.illness.contains("Aids") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Skin Infection:</span> <span>\(data.illness.contains("Skin Infection") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Auto-immunity:</span> <span>\(data.illness.contains("Auto-immunity") ? "Yes" : "No")</span></p>
                                    </td>
                                    <td width="33.33%" style="padding: 0 15px;">
                                        <p><span style="font-weight:bold">Acne:</span> <span>\(data.illness.contains("Acne Infection") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Ichthyosis:</span> <span>\(data.illness.contains("Ichthyosis") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Heart Disease:</span> <span>\(data.illness.contains("Heart Disease") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">High Blood Pressure:</span> <span>\(data.illness.contains("High Blood Pressure") ? "Yes" : "No")</span></p>
                                    </td>
                                    <td width="33.33%" style="padding:0 15px;">
                                        <p><span style="font-weight:bold">Diabetes:</span> <span>\(data.illness.contains("Diabetes") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Alcohol:</span> <span>\(data.illness.contains("Alcohol") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Prone to Faintness:</span> <span>\(data.illness.contains("Prone to Faintness") ? "Yes" : "No")</span></p>
                                        <p><span style="font-weight:bold">Epilepsy:</span> <span>\(data.illness.contains("Epilepsy") ? "Yes" : "No")</span></p>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3" style="height:150px;">
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr><!-- end tr -->
                    <div style="page-break-before:always">&nbsp;</div>
                    <tr>
                        <td>
                            <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td colspan="2" style="padding:15px;">
                                        <h2 style="margin-top:0px;border-bottom: 2px solid #c2c2c2;text-align: center;font-weight: 500;">LEGAL</h2>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2" style="padding:0 15px;">
                                        <p style="font-size:15px;line-height: normal">
                                            By completing and signing this form, I acknowledge that I have been given the full opportunity to ask any
                                            all questions which I might have about obtaining a tattoo from \(businessModel.shopName) TATTOO STUDIO and
                                            that all of my questions have been answered to my full and total satisfaction. I specifically acknowledge that I
                                            have been advised of the facts and matters set forth, and I agree as follows (Please initial each statement
                                            below):
                                        </p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">I am at least 18 years old, I do not have a heart condition. I do not have epilepsy. I do not have  hepatitis A,B or C. I am currently not under the influence of any drugs or alcohol. I am not pregnant.</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">To the best of my knowledge i do not have any physical, mental or medial impairment or disability which might effect me well being as a direct result of my decision to have a tattoo or body piercing related service performed at this time at \(businessModel.shopName).</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">I agree to follow all aftercare instructions concerning the care of my tattoo or piercing during the healing process and I agree that any touch up work due to my negligence will be done at may own expense.</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">Being of sound mind and body, I hereby release and and all persons representing \(businessModel.shopName) from any and all responsibility.</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">I agree not to sue \(businessModel.shopName) in connection with any damages, claims, demands, rights or any other cause of action whatsoever as a result of personal injury/damages to or death of a person or ones self resulting in my decision to have a tattoo or body piercing related service performed my \(businessModel.shopName).</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">I agree that for myself, my hers or any assigned legal representatives to hold \(businessModel.shopName) responsible for any /all damages, cause of actions, claims, judgments. Cost of litigation attorneys fees or any and all costs and expenses which could arise from my decision to have a tattoo/piercing related services performed  by \(businessModel.shopName).</p>
                                    </td>
                                </tr>
                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">I represent and warrant to \(businessModel.shopName) the following information is true and correct. LEGAL AGE</p>
                                    </td>
                                </tr>

                                <tr style="vertical-align: top">
                                    <td width="10%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal;"> AR </p>
                                    </td>
                                    <td width="80%" style="padding:15px;">
                                        <p style="font-size:15px;line-height: normal">Minors may receive body piercings with proof of legal guardian approval with proper paperwork and identification.</p>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr><!-- end tr -->

                    <!-- 1 Column Text + Button : END -->
                </table>
            </div>
        </center>
    </body>

    </html>
    """
}


func createPDF(html: String, formmatter: UIViewPrintFormatter, filename: String) -> String {
       // From: https://gist.github.com/nyg/b8cd742250826cb1471f

      

       // 2. Assign print formatter to UIPrintPageRenderer
       let render = UIPrintPageRenderer()
       render.addPrintFormatter(formmatter, startingAtPageAt: 0)

       // 3. Assign paperRect and printableRect
       let page = CGRect(x: 0, y: 0, width: 595.2, height: 841.8) // A4, 72 dpi
       let printable = page.insetBy(dx: 0, dy: 0)

       render.setValue(NSValue(cgRect: page), forKey: "paperRect")
       render.setValue(NSValue(cgRect: printable), forKey: "printableRect")

       // 4. Create PDF context and draw
       let pdfData = NSMutableData()
       UIGraphicsBeginPDFContextToData(pdfData, CGRect.zero, nil)

       for i in 1...render.numberOfPages {

           UIGraphicsBeginPDFPage();
           let bounds = UIGraphicsGetPDFContextBounds()
           render.drawPage(at: i - 1, in: bounds)
       }

       UIGraphicsEndPDFContext();

       // 5. Save PDF file
       let path = "\(NSTemporaryDirectory())\(filename).pdf"
       pdfData.write(toFile: path, atomically: true)
       print("open \(path)")

       return path
   }
