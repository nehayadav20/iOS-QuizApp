import UIKit

class ScoreCardController: UIViewController {
    @IBOutlet weak var ShowScore1: UILabel!
    @IBOutlet weak var ShowScore2: UILabel!
    @IBOutlet weak var ShowScore3: UILabel!
    @IBOutlet weak var ShowTotalScore: UILabel!
    @IBOutlet weak var currentScoreLabel: UILabel!
    
    
    
    
    var finalScore: Int = 0
    var levelScores: [Int] = []
    var attemptedQuestions: Int = 0
    var accuracy:Int=0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if finalScore != 0 {
            print("accuracy:",accuracy)
            print("attemptedquestion:",attemptedQuestions)
            accuracy=((finalScore/attemptedQuestions)*100)
            let accuracy = (Double(finalScore) / Double(attemptedQuestions)) * 100
            let accuracyPercentage = Int(accuracy)
            print("accuracy:",accuracyPercentage)
            currentScoreLabel.text = "Accuracy: \(accuracyPercentage)%"
            currentScoreLabel.isHidden = false
        } else {
            currentScoreLabel.isHidden = true
        }
        
        ShowScore1.text = "\(levelScores.count > 0 ? levelScores[0] : 0)/5"
        ShowScore2.text = "\(levelScores.count > 1 ? levelScores[1] : 0)/5"
        ShowScore3.text = "\(levelScores.count > 2 ? levelScores[2] : 0)/5"
        ShowTotalScore.text = "Total: \(finalScore)/15"
    }
    
    @IBAction func gotoQuiz(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "HomePage", bundle: nil)
        if let quizVC = storyboard.instantiateViewController(withIdentifier: "HomePageController") as? HomePageController {
            quizVC.modalPresentationStyle = .fullScreen
            self.present(quizVC, animated: true, completion: nil)
        }
    }
    
    
    @IBAction func Exit(_ sender: UIButton) {
        let alert = UIAlertController(title: "Exit Quiz", message: "Are you sure you want to exit the app?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Exit", style: .destructive, handler: { _ in
            exit(0) 
        }))
        
        self.present(alert, animated: true, completion: nil)
    }
}
