//
//  MovieUITableViewCell.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 05/03/26.
//

import UIKit
import SwiftUI

class MovieUITableViewCell: UITableViewCell {
    func setup(movieTitle: String, posterURL: String?){
        self.contentConfiguration = UIHostingConfiguration { MovieCellView(movieTitle: movieTitle, posterURL: posterURL) }
    }
}
