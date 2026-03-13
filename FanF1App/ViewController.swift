//
//  ViewController.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 23/02/26.
//

import UIKit

import UIKit

class ViewController: UIViewController {

    private let viewModel = DriversViewModel(controller: F1Controller()) // usa F1Controller() por default

    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Drivers"
        view.backgroundColor = .systemBackground

        setupTableView()
        bindAndLoad()
 
    }

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)

        tableView.dataSource = self
        tableView.delegate = self

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func bindAndLoad() {
        // Cargar datos
        Task { [weak self] in
            guard let self else { return }
            await self.viewModel.loadDrivers()

            // Como el VM es @MainActor, esto ya corre en main.
            if let msg = self.viewModel.errorMessage {
                self.showError(msg)
            }

            self.tableView.reloadData()
        }
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.drivers.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)

        let d = viewModel.drivers[indexPath.row]

        // Ajusta esto a tu modelo real:
        let name = "#\(d.driverNumber) \(d.firstName)\(d.lastName) "
        let team = d.teamName

        var content = cell.defaultContentConfiguration()
        content.text = name
        content.secondaryText = team
        cell.contentConfiguration = content

        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let d = viewModel.drivers[indexPath.row]
        // Aquí luego navegas a detalle (otro VC) con d.driver_number, etc.
        print("Seleccionado: \(d)")
        
    }
  
}

