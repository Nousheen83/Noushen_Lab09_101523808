import UIKit
import CoreData

class TaskListViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    var tasks: [Task] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        fetchTasks()
    }

    func fetchTasks() {
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        do {
            tasks = try context.fetch(Task.fetchRequest())
            tableView.reloadData()
        } catch {
            print("Fetch error")
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .default, reuseIdentifier: "cell")
        cell.textLabel?.text = tasks[indexPath.row].name
        return cell
    }

    // Delete
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {
            let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
            context.delete(tasks[indexPath.row])

            try? context.save()
            fetchTasks()
        }
    }

    // Edit
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let alert = UIAlertController(title: "Edit Task", message: "", preferredStyle: .alert)
        alert.addTextField()

        let tf = alert.textFields![0]
        tf.text = tasks[indexPath.row].name

        let save = UIAlertAction(title: "Save", style: .default) { _ in
            self.tasks[indexPath.row].name = tf.text

            let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
            try? context.save()
            self.fetchTasks()
        }

        alert.addAction(save)
        present(alert, animated: true)
    }
}