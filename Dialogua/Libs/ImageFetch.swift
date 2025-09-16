//
//  ImageHelper.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import Foundation

struct ImageHelper {
    private static let config = AppConfig()
     
    static func bannerURL(from fileName: String) -> URL? {
        return config.apiURL.appendingPathComponent(fileName)
    }
}


