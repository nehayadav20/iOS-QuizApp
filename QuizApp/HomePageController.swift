import UIKit

class HomePageController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func goToGame(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "QuizScreen", bundle: nil)
        if let quizVC = storyboard.instantiateViewController(withIdentifier: "QuizController") as? QuizController {
            quizVC.modalPresentationStyle = .fullScreen
            self.present(quizVC, animated: true, completion: nil)
        }
    }
    
    
    @IBAction func viewScoreCard(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "ScoreCard", bundle: nil)
        if let quizVC = storyboard.instantiateViewController(withIdentifier: "ScoreCard") as? ScoreCardController {
            quizVC.modalPresentationStyle = .fullScreen
            self.present(quizVC, animated: true, completion: nil)
        }
    }
    
    
}
