import UIKit
import CleverTapSDK
class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the
    }
    
    
    @IBAction func goToLogin(_ sender: UIButton) {
        
        let storyboard = UIStoryboard(name: "LoginPage", bundle: nil) // Use LoginPage.storyboard
        if let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginView") as? LoginView {
            loginVC.modalPresentationStyle = .fullScreen
            self.present(loginVC, animated: true, completion: nil)
        }
    }
    
}

