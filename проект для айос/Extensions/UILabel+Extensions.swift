//
//  UILabel+Extensions.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

extension UILabel {
    
    static func makeLabel(font: UIFont, lines: Int = 1) -> UILabel {
        let label = UILabel()
        label.font = font
        label.numberOfLines = lines
        return label
    }
}
