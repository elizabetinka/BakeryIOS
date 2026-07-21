//
//  AppConfig.swift
//  Bakery
//
//  Created by Елизавета Кравченкова   on 17.04.2025.
//

import Foundation

struct AppConfig{
    static let phoneRegex = #"^((8|\+7)[\- ]?)(\(?\d{3}\)?[\- ]?)[\d\- ]{7}$"#
    static let baseUrl = "https://api.jsonbin.io/v3/b/"
    static let secretFilename = "userSecrets"
    static let secretType = "txt"
    static let keysFilename = "keySecrets"
    static let keysType = "json"
    static let timeoutIntervalForRequest : TimeInterval = 30
    static let timeoutIntervalForResource : TimeInterval = 60
}
