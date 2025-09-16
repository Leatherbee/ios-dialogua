//
//  ImageHelper.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import Foundation

struct ImageFetch {
    private static let config = AppConfig()
    private static let bannerPath = "/uploads/levels/banners/"
    
    static func bannerURL(from fileName: String) -> URL? {
        print(config.apiURL
            .appendingPathComponent(bannerPath)
            .appendingPathComponent(fileName))
        return config.apiURL
            .appendingPathComponent(bannerPath)
            .appendingPathComponent(fileName)
    }
}


