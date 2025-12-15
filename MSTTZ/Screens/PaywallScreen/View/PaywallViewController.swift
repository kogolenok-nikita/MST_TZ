import UIKit

protocol PaywallViewProtocol: AnyObject {
    func updatePriceLabel(plan: SubscriptionPlan)
    func showPurchaseSuccess()
    func showPurchaseError(_ message: String)
    func dismissPaywall()
}

final class PaywallViewController: UIViewController {
    
    // MARK: - Variable
    private let presenter: PaywallPresenterProtocol
    // MARK: - GUI Variable
    private let titleLbl = UILabel()
    private let monthlyBtn = UIButton(type: .custom)
    private let yearlyBtn = UIButton(type: .custom)
    private let continueBtn = UIButton(type: .system)
    
    // MARK: - Init
    init(presenter: PaywallPresenterProtocol) {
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
        
        setupView()
        presenter.viewDidLoad()
        presenter.monthlySelected()
    }
    
    // MARK: - Methods
    private func setupView() {
        titleLbl.text = "Title Paywall"
        titleLbl.font = .systemFont(ofSize: 20, weight: .bold)
        titleLbl.textColor = .white
        titleLbl.textAlignment = .center
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLbl)
        
        monthlyBtn.setTitle("199/месяц", for: .normal)
        monthlyBtn.titleLabel?.font = .systemFont(ofSize: 22, weight: .semibold)
        monthlyBtn.setTitleColor(.white, for: .normal)
        monthlyBtn.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        monthlyBtn.layer.cornerRadius = 16
        monthlyBtn.layer.borderWidth = 1
        monthlyBtn.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.5).cgColor
        monthlyBtn.translatesAutoresizingMaskIntoConstraints = false
        monthlyBtn.addTarget(self, action: #selector(monthlyTapped), for: .touchUpInside)
        view.addSubview(monthlyBtn)
        
        yearlyBtn.setTitle("999/год", for: .normal)
        yearlyBtn.titleLabel?.font = .systemFont(ofSize: 22, weight: .semibold)
        yearlyBtn.setTitleColor(.white, for: .normal)
        yearlyBtn.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        yearlyBtn.layer.cornerRadius = 16
        yearlyBtn.layer.borderWidth = 1
        yearlyBtn.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.5).cgColor
        yearlyBtn.translatesAutoresizingMaskIntoConstraints = false
        yearlyBtn.addTarget(self, action: #selector(yearlyTapped), for: .touchUpInside)
        view.addSubview(yearlyBtn)
        
        continueBtn.setTitle("Продолжить", for: .normal)
        continueBtn.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        continueBtn.backgroundColor = .white
        continueBtn.setTitleColor(.systemPurple, for: .normal)
        continueBtn.layer.cornerRadius = 16
        continueBtn.translatesAutoresizingMaskIntoConstraints = false
        continueBtn.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)
        view.addSubview(continueBtn)
        
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
            titleLbl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            monthlyBtn.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 40),
            monthlyBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            monthlyBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            monthlyBtn.heightAnchor.constraint(equalToConstant: 56),
            
            yearlyBtn.topAnchor.constraint(equalTo: monthlyBtn.bottomAnchor, constant: 20),
            yearlyBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            yearlyBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            yearlyBtn.heightAnchor.constraint(equalToConstant: 56),
            
            continueBtn.topAnchor.constraint(equalTo: yearlyBtn.bottomAnchor, constant: 40),
            continueBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            continueBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            continueBtn.heightAnchor.constraint(equalToConstant: 56),
        ])
    }
    
    // MARK: - Actions
    @objc private func monthlyTapped() {
        monthlyBtn.backgroundColor = .systemBlue.withAlphaComponent(0.7)
        yearlyBtn.backgroundColor = .systemGreen.withAlphaComponent(0.3)
        presenter.monthlySelected()
    }
    
    @objc private func yearlyTapped() {
        yearlyBtn.backgroundColor = .systemGreen.withAlphaComponent(0.7)
        monthlyBtn.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        presenter.monthlySelected()
    }
    
    @objc private func continueTapped() {
        presenter.continueButtonTapped()
    }
}

// MARK: - PaywallViewProtocol
extension PaywallViewController: PaywallViewProtocol {
    func updatePriceLabel(plan: SubscriptionPlan) {
        DispatchQueue.main.async { [weak self] in
            self?.monthlyBtn.setTitle(SubscriptionPlan.monthly.title, for: .normal)
            self?.yearlyBtn.setTitle(SubscriptionPlan.yearly.title, for: .normal)
        }
    }

    func showPurchaseSuccess() {
        let alert = UIAlertController(title: "Успех!", message: "Premium активирован!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Перейти", style: .default) { _ in
            self.dismiss(animated: true)
        })
        present(alert, animated: true)
    }
    
    func showPurchaseError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Повторить", style: .default))
        present(alert, animated: true)
    }
    
    func dismissPaywall() {
        dismiss(animated: true)
    }
}
