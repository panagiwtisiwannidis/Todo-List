

import UIKit
import CoreData
import DynamicColor

class CategoryViewController: SwipeTableViewController {
    var categories = [Category]()
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadCategories()
        tableView.rowHeight = 80.0
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress))
        tableView.addGestureRecognizer(longPress)
        
    }
    //MARK: - TableView DataSource Methods
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categories.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = super.tableView(tableView, cellForRowAt: indexPath)
        cell.textLabel?.text = categories[indexPath.row].name
        
        let palette = ColorManager.shared.gradientPalette(for: categories.count)
        cell.backgroundColor = palette[indexPath.row]
        
        return cell
    }
    
    
    

    @IBAction func addButtonPressed(_ sender: UIBarButtonItem) {
        var textField = UITextField()
        let alert = UIAlertController(title: "Add new Category", message: "", preferredStyle: .alert)
        
        let action = UIAlertAction(title: "Add Category", style: .default) { action in
            let newCategory = Category(context: self.context)
            newCategory.name = textField.text
            
            self.categories.append(newCategory)
            self.saveCategories()
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        alert.addAction(cancelAction)
        alert.addAction(action)
        alert.addTextField { (field) in
            textField = field
            field.placeholder = "Add a new category"
            
        }
        present(alert, animated: true)
    }
    //MARK: - TableView Delegate Methods
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "goToItems", sender: self)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationVC = segue.destination as! TodoListViewController
        
        if let indexPath = tableView.indexPathForSelectedRow {
            destinationVC.selectedCategory = categories[indexPath.row]
        }
    }
    

    //MARK: - Data Manipulation Methods
    func saveCategories(){
        do{
            try context.save()
        }catch{
            print("Error in saving category \(error)")
        }
        tableView.reloadData()
    }
    
    
    func loadCategories(with request: NSFetchRequest<Category> = Category.fetchRequest()){
        do{
            categories = try context.fetch(request)
        }catch{
            print("Error in loading categories \(error)")
        }
        tableView.reloadData()
    }
    @objc func handleLongPress(gesture: UILongPressGestureRecognizer) {
        if gesture.state == .began {
            let point = gesture.location(in: tableView)
            if let indexPath = tableView.indexPathForRow(at: point) {
                editCategory(at: indexPath)
            }
        }
    }
    //MARK: - Edit Categories
    func editCategory(at indexPath: IndexPath) {
        let category = categories[indexPath.row]
        
        var textField = UITextField()
        let alert = UIAlertController(title: "Edit Category", message: nil, preferredStyle: .alert)
        
        alert.addTextField { field in
            textField = field
            textField.text = category.name // προγεμισμένο με το παλιό όνομα
        }
        
        let saveAction = UIAlertAction(title: "Save", style: .default) { _ in
            if let newName = textField.text, !newName.isEmpty {
                category.name = newName
                do {
                    try self.context.save()
                } catch {
                    print("Error saving edited category: \(error)")
                }
                self.tableView.reloadData()
            }
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        alert.addAction(saveAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }

    //MARK: - Delete Data From Swipe
    override func updateModel(at indexPath: IndexPath) {
        let itemToDelete = self.categories[indexPath.row]
        self.context.delete(itemToDelete)
        self.categories.remove(at: indexPath.row)
        do{
            try self.context.save()
        }catch{
            print("Error saving context after delete \(error)")
        }
    }
    //MARK: - Recalculate Color Palette
    override func recalculatePalette() {
        palette = ColorManager.shared.gradientPalette(for: categories.count)
    }
    
    
    //MARK: - Title Color
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        let dynamicTitleColor = UIColor { traitCollection in
            switch traitCollection.userInterfaceStyle {
            case .dark:
                return .white
            default:
                return .black
            }
        }
        let dynamicButtonColor = UIColor { traitCollection in
                switch traitCollection.userInterfaceStyle {
                case .dark:
                    return .white
                default:
                    return .black
                }
            }
        navigationController?.navigationBar.tintColor = dynamicButtonColor
        
        appearance.titleTextAttributes = [.foregroundColor: dynamicTitleColor]
        appearance.largeTitleTextAttributes = [.foregroundColor: dynamicTitleColor]
        
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        
        
    }

}


