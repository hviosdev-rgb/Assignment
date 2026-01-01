//
//  LoaderManager.swift
//  AssignmentApp
//
//  Created by hitesh ahir on 31/12/25.
//

import UIKit
import NVActivityIndicatorView

final class LoaderManager {

    static let shared = LoaderManager()

    private var indicator: NVActivityIndicatorView?

    private init() {}

    func show() {
        guard let window = UIApplication.shared.windows.first else { return }

        if indicator == nil {
            let size: CGFloat = 50
            indicator = NVActivityIndicatorView(
                frame: CGRect(
                    x: (window.frame.width - size) / 2,
                    y: (window.frame.height - size) / 2,
                    width: size,
                    height: size
                ),
                type: .ballSpinFadeLoader,
                color: .systemBlue,
                padding: nil
            )
        }

        if let indicator = indicator {
            window.addSubview(indicator)
            indicator.startAnimating()
        }
    }

    func hide() {
        indicator?.stopAnimating()
        indicator?.removeFromSuperview()
    }
}
