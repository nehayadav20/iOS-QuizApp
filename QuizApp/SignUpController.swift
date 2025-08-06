

import UIKit
import CleverTapSDK

class SignUpController : UIViewController{
    
    
    @IBOutlet weak var name: UITextField!
    
    
    @IBOutlet weak var email: UITextField!
    
    @IBOutlet weak var password: UITextField!
    
    
    @IBOutlet weak var Username: UITextField!
    
    
    @IBAction func goToHome(_ sender: UIButton) {
        
        
        guard let name = name.text?.trimmingCharacters(in: .whitespacesAndNewlines), !name.isEmpty,
              let email = email.text?.trimmingCharacters(in: .whitespacesAndNewlines), !email.isEmpty,
              let password = password.text?.trimmingCharacters(in: .whitespacesAndNewlines), !password.isEmpty,
              let username = Username.text?.trimmingCharacters(in: .whitespacesAndNewlines), !username.isEmpty else {

            showAlert(message: "All fields (Username, Name, Email, and Password) are required.")
            return
        }
        
        UserDefaults.standard.set(username, forKey: "signedUpUsername")
        UserDefaults.standard.set(email, forKey: "signedUpEmail")
         

       
            let nameRegex = "^[A-Za-z ]+$"
            if !NSPredicate(format: "SELF MATCHES %@", nameRegex).evaluate(with: name) {
                showAlert(message: "Name should contain alphabets only.")
                return
            }

            
            let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
            if !NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email) {
                showAlert(message: "Please enter a valid email address.")
                return
            }
        func showAlert(message: String) {
            let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
        }
        
        
        let profileData: Dictionary<String, AnyObject> = [
            "Name": name as AnyObject,
            "Email": email as AnyObject,
            "Identity": email as AnyObject,
            "UserName": username as AnyObject,
            "MSG-email": true as AnyObject,
            "MSG-sms": true as AnyObject,
            "MSG-push": true as AnyObject
        ]
        
        CleverTap.sharedInstance()?.onUserLogin(profileData)
        CleverTap.sharedInstance()?.recordEvent("Login Page")
        
        
        
        
        let storyboard = UIStoryboard(name: "LoginPage", bundle: nil)
        if let quizVC = storyboard.instantiateViewController(withIdentifier: "LoginView") as? LoginView {
            quizVC.modalPresentationStyle = .fullScreen
            self.present(quizVC, animated: true, completion: nil)
        }
    }
    
    @IBAction func goToLogin(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "LoginPage", bundle: nil) // Use LoginPage.storyboard
        if let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginView") as? LoginView {
            loginVC.modalPresentationStyle = .fullScreen
            self.present(loginVC, animated: true, completion: nil)
        }
    }
    
    
    
    
}
