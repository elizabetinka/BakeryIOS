//
//  SecretService.swift
//  Bakery
//
//  Created by Елизавета Кравченкова   on 20.04.2025.
//

import Foundation

enum SecretServiceError: Error {
    case authFailed(message: String)
}

class SecretService {    
    private static let filename = AppConfig.secretFilename
    private static let fileType = AppConfig.secretType
    
    private static let keyFilename = AppConfig.keysFilename
    private static let keyFileType = AppConfig.keysType
    
    static func getCredentials() -> (String?, String?,Error?) {
        if let path = Bundle.main.path(forResource: filename, ofType: fileType) {
            
            do {
                let content = try String(contentsOfFile: path, encoding: .utf8)
                let words = content.split(separator: " ")
                guard words.count == 1 else {
                    return (nil,nil,SecretServiceError.authFailed(message: "не удалось распознать формат файла секретов"))
                }
                let cleaned = String(words[0]).trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
                return (cleaned, "", nil)
                
            } catch {
                return (nil,nil,SecretServiceError.authFailed(message: "не удалось прочитать файл с секретами"))
            }
        }
        return (nil,nil,SecretServiceError.authFailed(message: "нет файла с секретами"))
    }
    
    static func getKey(for service: String ) -> (String?,Error?) {
        guard
            let url = Bundle.main.url(forResource: keyFilename, withExtension: keyFileType),
            let data = try? Data(contentsOf: url),
            let ids = try? JSONDecoder().decode([String: String].self, from: data)
        else {
            return (nil, SecretServiceError.authFailed(message: "Не удалось прочитать файл с ключами"))
        }

        guard let key = ids[service] else {
            return (nil, SecretServiceError.authFailed(message: "Ключ '\(service)' не найден"))
        }

        return (key, nil)
    }
}
