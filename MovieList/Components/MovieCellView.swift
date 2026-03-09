//
//  MovieCellView.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 05/03/26.
//

import SwiftUI

struct MovieCellView: View {
    let movieTitle: String
    let posterURL: String?
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: posterURL ?? "")) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable() //possibilita para mudar o tamanho da imagem
                        .scaledToFill()
                case .failure, .empty:
                    Image(systemName: "film")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.gray)
                @unknown default:
                    Image(systemName: "film")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.gray)
                }
            }
                .scaledToFit() //pegar o tamanho da imagem para não ficar nem muito esticado e nem muito comprimido
                .frame(width: 40, height: 40) //modificar largura e altura
                .foregroundStyle(.gray) //cor
            Text(movieTitle)
                .lineLimit(2) //limite de linhas
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
    }
}

#Preview {
    MovieCellView(movieTitle: "Example Movie", posterURL: nil)
}
