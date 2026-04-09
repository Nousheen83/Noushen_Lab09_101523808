import UIKit
import CoreData

class AddTaskViewController: UIViewController {

    @IBOutlet weak var taskField: UITextField!

    @IBAction func addTask(_ sender: UIButton) {
        guard let text = taskField.text, !text.isEmpty else { return }

        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        let task = Task(context: context)
        task.name = text

        do {
            try context.save()
            taskField.text = ""
        } catch {
            print("Save error")
        }
    }
}