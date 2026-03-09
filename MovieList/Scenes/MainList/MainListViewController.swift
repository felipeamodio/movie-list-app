//
//  MainListViewController.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 04/03/26.
//

import UIKit

class MainListViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    // MARK: - Properties
    lazy var tableView: UITableView = {
        let tableView: UITableView = .init()
        tableView.backgroundColor = .lightGray
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    lazy var searchController: UISearchController = {
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search movies..."
        return searchController
    }()
    
    let viewModel: MainListViewModelProtocol
    var values: [Movies] = []
    var isSearching: Bool {
        return searchController.isActive && !(searchController.searchBar.text?.isEmpty ?? true)
    }
    
    // MARK: - Initialize
    init(viewModel: MainListViewModelProtocol){
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - ViewController life cycle
    override func loadView() {
        super.loadView()
        view.backgroundColor = .white
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(MovieUITableViewCell.self, forCellReuseIdentifier: "MovieCellView")
        
        // Setup search controller
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
        
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Movies"
        Task {
            do {
                self.values = try await viewModel.loadData()
                tableView.reloadData()
            } catch {
                //erro
            }
        }
    }
    
    // MARK: - TableView SetUp
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return values.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCellView", for: indexPath) as! MovieUITableViewCell
        let movie = values[indexPath.row]
        let posterURL = movie.posterPath.map { API.posterPath(path: $0).baseURL + API.posterPath(path: $0).endpoint }
        cell.setup(movieTitle: movie.title, posterURL: posterURL)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedMovie = values[indexPath.row]
        let detailViewController = MovieDetailViewController(movie: selectedMovie)
        navigationController?.pushViewController(detailViewController, animated: true)
    }
    
    // Context menu for long press - Add to favorites
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        let movie = values[indexPath.row]
        let favoritesManager = FavoritesManager.shared
        
        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { _ in
            let isFavorite = favoritesManager.isFavorite(movie)
            
            let favoriteAction = UIAction(
                title: isFavorite ? "Remove from Favorites" : "Add to Favorites",
                image: UIImage(systemName: isFavorite ? "heart.slash.fill" : "heart.fill")
            ) { _ in
                favoritesManager.toggleFavorite(movie)
            }
            
            let viewDetailAction = UIAction(
                title: "View Details",
                image: UIImage(systemName: "info.circle")
            ) { [weak self] _ in
                let detailViewController = MovieDetailViewController(movie: movie)
                self?.navigationController?.pushViewController(detailViewController, animated: true)
            }
            
            return UIMenu(title: "", children: [favoriteAction, viewDetailAction])
        }
    }

}

// MARK: - UISearchResultsUpdating
extension MainListViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        guard let searchText = searchController.searchBar.text, !searchText.isEmpty else {
            // If search text is empty, load popular movies again
            Task {
                do {
                    self.values = try await viewModel.loadData()
                    await MainActor.run {
                        tableView.reloadData()
                    }
                } catch {
                    // Handle error
                    print("Error loading popular movies: \(error)")
                }
            }
            return
        }
        
        // Perform search with the entered text
        Task {
            do {
                self.values = try await viewModel.searchMovies(query: searchText)
                await MainActor.run {
                    tableView.reloadData()
                }
            } catch {
                // Handle error
                print("Error searching movies: \(error)")
            }
        }
    }
}

