import UIKit
import CleverTapSDK
struct Question {
    let text: String
    let options: [String]
    let correctIndex: Int
}

struct Level {
    let title: String
    let questions: [Question]
}
class QuizController: UIViewController {
    
    @IBOutlet weak var nextLevelButton: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var levelNameLabel: UILabel!
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet var optionButtons: [UIButton]!
    @IBOutlet weak var totalScoreLabel: UILabel!
    
    var currentLevel: Int = 0
    var levels: [Level] = []
    var currentQuestionIndex = 0
    var selectedAnswers: [Int?] = []
    var correctAnswers = 0
    var startTime: Date?
    var totalCorrectAnswers = 0
    var levelScores: [Int] = []
    var totalQuestionsAttempted = 0
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startTime = Date()
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let formattedStartTime = formatter.string(from: startTime!)
        
        // Send "QuizStarted" event to CleverTap
        let props: [String: Any] = [
            "StartTime": formattedStartTime
        ]
        CleverTap.sharedInstance()?.recordEvent("QuizStarted", withProps: props)
        
        setupLevels()
        selectedAnswers = Array(repeating: nil, count: levels[currentLevel].questions.count)
        
        levelNameLabel.text = levels[currentLevel].title
        nextLevelButton.isHidden = true
        
        showQuestion()
        if currentLevel == 0 {
            levelScores = []
        }
    }
    
    func setupLevels() {
        levels = [
            Level(title: "Level 1", questions: [
                Question(text: "Q:1 2+2=?", options: ["3", "4", "5", "6"], correctIndex: 1),
                Question(text: "Q:2 Capital of India?", options: ["Mumbai", "Delhi", "Chennai", "Kolkata"], correctIndex: 1),
                Question(text: "Q:3 What color do you get when you mix red and white?", options: ["Pink", "Orange", "Purple", "Brown"], correctIndex: 0),
                Question(text: "Q:4 Which animal is known as the 'King of the Jungle'?", options: ["Tiger", "Lion", "Elephant", "Leopard"], correctIndex: 1),
                Question(text: "Q:5 How many days are there in a leap year?", options: ["365", "366", "364", "360"], correctIndex: 1),
            ]),
            Level(title: "Level 2", questions: [
                Question(text: "Q:1 Which number comes next in the sequence: 2, 4, 8, 16, ?", options: ["18", "20", "32", "24"], correctIndex: 2),
                Question(text: "Q:2 What is the square root of 144?", options: ["11", "12", "13", "14"], correctIndex: 1),
                Question(text: "Q:3 Which country is both in Europe and Asia?", options: ["Russia", "Germany", "Turkey", "Spain"], correctIndex: 2),
                Question(text: "Q:4 If you rearrange the letters 'CIFAIPC', you get the name of a:", options: ["Country", "Ocean", "City", "Animal"], correctIndex: 1), 
                Question(text: "Q:5 Which gas do plants absorb from the atmosphere?", options: ["Oxygen", "Nitrogen", "Carbon Dioxide", "Helium"], correctIndex: 2),
            ]),
            Level(title: "Level 3", questions: [
                Question(text: "Q:1 Which number logically replaces the question mark: 3, 9, 27, ?", options: ["54", "72", "81", "243"], correctIndex: 2),
                Question(text: "Q:2 Which word doesn't belong: Apple, Banana, Carrot, Mango?", options: ["Apple", "Banana", "Carrot", "Mango"], correctIndex: 2),
                Question(text: "Q:3 ALL SQUARES are RECTANGLES, and ALL RECTANGLES are SHAPES, then ALL SQUARES are:", options: ["Triangles", "Shapes", "Lines", "None"], correctIndex: 1),
                Question(text: "Q:4 Solve: (5 + 3) × 2 - 4 ÷ 2", options: ["12", "14", "16", "10"], correctIndex: 1),
                Question(text: "Q:5 If a train travels 60 km in 1 hour and another 90 km in 1.5 hours, what is the average speed?", options: ["60 km/h", "62 km/h", "65 km/h", "66 km/h"], correctIndex: 0),
            ])
        ]
    }
    func showQuestion() {
        let currentQuestion = levels[currentLevel].questions[currentQuestionIndex]
        questionLabel.text = currentQuestion.text
        
        for (i, btn) in optionButtons.enumerated() {
            btn.setTitle(currentQuestion.options[i], for: .normal)
            btn.setTitleColor(.white, for: .normal)
            btn.backgroundColor = .systemBlue
            btn.tag = i
            if let selected = selectedAnswers[currentQuestionIndex] {
                btn.isEnabled = false
                let correctIndex = currentQuestion.correctIndex
                if selected == i {
                    btn.backgroundColor = (selected == correctIndex) ? .systemGreen : .systemRed
                } else if i == correctIndex {
                    btn.backgroundColor = .systemGreen
                }
            } else {
                btn.isEnabled = true
            }
        }
        
        scoreLabel.text = "Score: \(correctAnswers)"
        let allAnswered = !selectedAnswers.contains(where: { $0 == nil })
        nextLevelButton.isHidden = !allAnswered

        // Determine if it's the last question of the last level
        let isLastQuestionInLevel = currentQuestionIndex == levels[currentLevel].questions.count - 1
        let isLastLevel = currentLevel == levels.count - 1

        if allAnswered {
            if isLastQuestionInLevel && isLastLevel {
                nextLevelButton.setTitle("Go To Scorecard", for: .normal)
            } else {
                nextLevelButton.setTitle("Next Level", for: .normal)
            }
        }
        
        if let nextButton = self.view.viewWithTag(999) as? UIButton {
            nextButton.isEnabled = true
            nextButton.alpha = 1.0
        }
        
        let questionNumber = "Question \(currentQuestionIndex + 1)"
        let props: [String: Any] = [
            "Question Id": questionNumber,
            "Level": currentLevel + 1
        ]
        CleverTap.sharedInstance()?.recordEvent("Question Shown", withProps: props)
    }
    
    @IBAction func optionSelected(_ sender: UIButton) {
        guard selectedAnswers[currentQuestionIndex] == nil else { return }
        
        let selectedIndex = sender.tag
        selectedAnswers[currentQuestionIndex] = selectedIndex
        totalQuestionsAttempted += 1
        
        let currentQuestion = levels[currentLevel].questions[currentQuestionIndex]
        let correctIndex = currentQuestion.correctIndex
        
        if selectedIndex == correctIndex {
            correctAnswers += 1
            totalCorrectAnswers += 1
            sender.backgroundColor = .systemGreen
        } else {
            sender.backgroundColor = .systemRed
            let correctButton = optionButtons.first { $0.tag == correctIndex }
            correctButton?.backgroundColor = .systemGreen
        }
        
        
        // Disable all buttons after one selection
        for btn in optionButtons {
            btn.isEnabled = false
        }
        
        // Update score display
        scoreLabel.text = "Score: \(correctAnswers)"
        totalScoreLabel.text = "\(totalCorrectAnswers)"
        
        
        let questionNumber = "Question \(currentQuestionIndex + 1)"
        let selectedOption = currentQuestion.options[selectedIndex]
        let status = selectedIndex == correctIndex ? "Correct" : "Incorrect"
        
        let props: [String: Any] = [
            "Question Id": questionNumber,
            "Selected option": selectedOption,
            "Status": status,
            "Level": currentLevel + 1
        ]
        
        CleverTap.sharedInstance()?.recordEvent("Question Answered", withProps: props)
        
        
        let allAnswered = !selectedAnswers.contains(where: { $0 == nil })
        let allCorrect = correctAnswers == levels[currentLevel].questions.count
        
        if allAnswered && allCorrect && currentLevel < levels.count - 1 {
            nextLevelButton.isHidden = false
        }
        
        if currentQuestionIndex == levels[currentLevel].questions.count - 1 {
            nextLevelButton.isHidden = false
            
            // Check if this is the last level
            if currentLevel == levels.count - 1 {
                
                nextLevelButton.setTitle("Go To Scorecard", for: .normal)
                
                let endTime = Date()
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
                let formattedEndTime = formatter.string(from: endTime)
                
                let props: [String: Any] = [
                    "CompletionTime": formattedEndTime,
                    "Total Score": totalCorrectAnswers,
                    "TotalLevels": levels.count,
                    "Questions Attempted": totalQuestionsAttempted
                ]
                CleverTap.sharedInstance()?.recordEvent("Quiz Completed", withProps: props)
            } else {
                // Not last level, keep "Next Level"
                nextLevelButton.setTitle("Next Level", for: .normal)
            }
        }
    }
    
    @IBAction func nextTapped(_ sender: UIButton) {
        guard currentQuestionIndex < levels[currentLevel].questions.count - 1 else {
            goToNextLevelOrSummary()
            return
        }
        currentQuestionIndex += 1
        showQuestion()
    }
    
    @IBAction func previousTapped(_ sender: UIButton) {
        if currentQuestionIndex > 0 {
            currentQuestionIndex -= 1
            showQuestion()
        }
    }
    
    func goToNextLevelOrSummary() {
        if currentLevel < levels.count - 1 {
            let storyboard = UIStoryboard(name: "QuizScreen", bundle: nil)
            if let nextLevelVC = storyboard.instantiateViewController(withIdentifier: "QuizController") as? QuizController {
                nextLevelVC.currentLevel = currentLevel + 1
                nextLevelVC.levels = levels
                self.navigationController?.pushViewController(nextLevelVC, animated: true)
            }
        } else {
            
            performSegue(withIdentifier: "goToScorecard", sender: self)
            
        }
    }
    
    @IBAction func nextLevelTapped(_ sender: UIButton) {
        levelScores.append(correctAnswers)
        if currentLevel >= levels.count - 1 {
            // All levels completed → go to ScoreCard
            let storyboard = UIStoryboard(name: "ScoreCard", bundle: nil)
            if let quizVC = storyboard.instantiateViewController(withIdentifier: "ScoreCard") as? ScoreCardController {
                quizVC.finalScore = totalCorrectAnswers
                quizVC.attemptedQuestions=totalQuestionsAttempted
                quizVC.levelScores = levelScores // Pass all level-wise scores
                quizVC.modalPresentationStyle = .fullScreen
                self.present(quizVC, animated: true, completion: nil)
            }
            return
        }
        currentLevel += 1
        currentQuestionIndex = 0
        correctAnswers = 0
        selectedAnswers = Array(repeating: nil, count: levels[currentLevel].questions.count)
        levelNameLabel.text = levels[currentLevel].title
        nextLevelButton.isHidden = true
        showQuestion()
    }
}
