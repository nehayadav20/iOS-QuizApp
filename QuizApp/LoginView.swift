import UIKit
import CleverTapSDK

class LoginView: UIViewController {
    
    
    @IBOutlet weak var Username: UITextField!
    
    
    
    @IBOutlet weak var Email: UITextField!
    
    
    @IBAction func login(_ sender: UIButton) {
        
        guard let Username = Username.text?.trimmingCharacters(in: .whitespacesAndNewlines), !Username.isEmpty,
              let email = Email.text?.trimmingCharacters(in: .whitespacesAndNewlines), !email.isEmpty
        else {
            showAlert(message: "All fields (Username and Email, ) are required.")
            return
        }
        
        func showAlert(message: String) {
            let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
        }
        
        let savedUsername = UserDefaults.standard.string(forKey: "signedUpUsername")
        let savedEmail = UserDefaults.standard.string(forKey: "signedUpEmail")
        
        if Username == savedUsername && email == savedEmail {
            let profileData: Dictionary<String, AnyObject> = [
                "UserName": Username as AnyObject,
                "Email": email as AnyObject,
                "Identity": email as AnyObject,
                "MSG-email": true as AnyObject,
                "MSG-sms": true as AnyObject,
                "MSG-push": true as AnyObject
            ]
            
            CleverTap.sharedInstance()?.onUserLogin(profileData)
            CleverTap.sharedInstance()?.recordEvent("Login Page")
            
            let storyboard = UIStoryboard(name: "HomePage", bundle: nil)
            if let quizVC = storyboard.instantiateViewController(withIdentifier: "HomePageController") as? HomePageController {
                quizVC.modalPresentationStyle = .fullScreen
                self.present(quizVC, animated: true, completion: nil)
            }
            
        } else {
            showAlert(message: "Invalid credentials. Please sign up first or check your details.")
        }
        
    }
    
    
    @IBAction func goToSignUp(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "SignUpPage", bundle: nil)
        if let quizVC = storyboard.instantiateViewController(withIdentifier: "SignUpController") as? SignUpController {
            quizVC.modalPresentationStyle = .fullScreen
            self.present(quizVC, animated: true, completion: nil)
        }
    }

}
