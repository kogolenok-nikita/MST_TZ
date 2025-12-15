import UIKit

protocol MainViewProtocol: AnyObject {
    
}

final class MainViewController: UIViewController {
    
    // MARK: - Variable
    private let presenter: MainPresenterProtocol
    
    // MARK: - GUI Variable
    lazy var mainImage: UIImageView = {
        let img = UIImageView()
        img.translatesAutoresizingMaskIntoConstraints = false
        img.image = UIImage(systemName: "house")
        img.contentMode = .scaleAspectFit
        return img
    }()
    
    lazy var mainTitle: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.text = "Title"
        lbl.textColor = .systemGray
        lbl.textAlignment = .center
        lbl.font = .systemFont(ofSize: 20, weight: .bold)
        lbl.numberOfLines = 0
        return lbl
    }()
    
    // MARK: - Init
    init(presenter: MainPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        presenter.attachView(self)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        addSubviews()
        setupConstraint()
        presenter.viewDidLoad()
    }
    // MARK: - Methods
    private func addSubviews() {
        view.addSubview(mainImage)
        view.addSubview(mainTitle)
    }
    
    private func setupConstraint() {
        NSLayoutConstraint.activate([
            mainImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mainImage.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            mainImage.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.5),
            mainImage.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.5),
            
            mainTitle.topAnchor.constraint(equalTo: mainImage.bottomAnchor, constant: 10),
            mainTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mainTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
        ])
    }
}

// MARK: - MainViewProtocol
extension MainViewController: MainViewProtocol {
}
