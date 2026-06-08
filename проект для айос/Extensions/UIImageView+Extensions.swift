//
//  UIImageView+Extensions.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

extension UIImageView {
    
    func loadImage(path: String?) {
        guard let path = path else {
            self.image = UIImage(systemName: "film")
            return
        }
        
        let urlString = Constants.imageBaseURL + path
        
        if let cached = ImageCache.shared.image(forKey: urlString) {
            self.image = cached
            return
        }
        
        guard let url = URL(string: urlString) else { return }
        
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                
                if let image = UIImage(data: data) {
                    
                    ImageCache.shared.set(image, forKey: urlString)
                    
                    await MainActor.run {
                        self.image = image
                    }
                }
            } catch {
                await MainActor.run {
                    self.image = UIImage(systemName: "film")
                }
            }
        }
    }
}
