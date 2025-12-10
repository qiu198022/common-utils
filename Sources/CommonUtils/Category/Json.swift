//
//  Json.swift
//  common-utils
//
//  Created by tutuzhou on 2025/11/8.
//

import Foundation

public extension Array {
    var jsonString: String? {
        if let data = try? JSONSerialization.data(withJSONObject: self, options: .prettyPrinted) {
            let str = String(data: data, encoding: .utf8)
            return str
        }
        return nil
    }
}


public extension Dictionary {
    var jsonString: String? {
        if let data = try? JSONSerialization.data(withJSONObject: self, options: .prettyPrinted) {
            let str = String(data: data, encoding: .utf8)
            return str
        }
        return nil
    }
}

// 扩展 Dictionary，但只适用于 Key 为 String 的情况
public extension Dictionary where Key == String {
    // MARK: - 字符串相关
    
    /// 获取字符串值
    func string(for key: String) -> String? {
        return self[key] as? String
    }
    
    /// 获取字符串值，带默认值
    func string(for key: String, default defaultValue: String = "") -> String {
        return (self[key] as? String) ?? defaultValue
    }
    
    /// 安全获取字符串，支持 Int/Double 自动转换
    func safeString(for key: String) -> String? {
        guard let value = self[key] else { return nil }
        
        switch value {
        case let stringValue as String:
            return stringValue
        case let intValue as Int:
            return String(intValue)
        case let doubleValue as Double:
            return String(doubleValue)
        case let floatValue as Float:
            return String(floatValue)
        case let boolValue as Bool:
            return boolValue ? "true" : "false"
        default:
            return nil
        }
    }
    
    // MARK: - 整数相关
    
    /// 获取整数值
    func int(for key: String) -> Int? {
        guard let value = self[key] else { return nil }
        
        if let intValue = value as? Int {
            return intValue
        } else if let stringValue = value as? String,
                  let intValue = Int(stringValue) {
            return intValue
        } else if let doubleValue = value as? Double {
            return Int(doubleValue)
        }
        return nil
    }
    
    /// 获取整数值，带默认值
    func int(for key: String, default defaultValue: Int = 0) -> Int {
        return int(for: key) ?? defaultValue
    }
    
    // MARK: - 浮点数相关
    
    /// 获取Double值
    func double(for key: String) -> Double? {
        guard let value = self[key] else { return nil }
        
        if let doubleValue = value as? Double {
            return doubleValue
        } else if let stringValue = value as? String,
                  let doubleValue = Double(stringValue) {
            return doubleValue
        } else if let intValue = value as? Int {
            return Double(intValue)
        } else if let floatValue = value as? Float {
            return Double(floatValue)
        }
        return nil
    }
    
    /// 获取Double值，带默认值
    func double(for key: String, default defaultValue: Double = 0.0) -> Double {
        return double(for: key) ?? defaultValue
    }
    
    // MARK: - 布尔值相关
    
    /// 获取布尔值
    func bool(for key: String) -> Bool? {
        guard let value = self[key] else { return nil }
        
        if let boolValue = value as? Bool {
            return boolValue
        } else if let stringValue = value as? String {
            let lowercased = stringValue.lowercased()
            if lowercased == "true" || lowercased == "1" || lowercased == "yes" {
                return true
            } else if lowercased == "false" || lowercased == "0" || lowercased == "no" {
                return false
            }
        } else if let intValue = value as? Int {
            return intValue != 0
        }
        return nil
    }
    
    /// 获取布尔值，带默认值
    func bool(for key: String, default defaultValue: Bool = false) -> Bool {
        return bool(for: key) ?? defaultValue
    }
    
    // MARK: - 日期相关
    
    /// 获取时间戳（毫秒）转为Date
    func date(for key: String) -> Date? {
        guard let timestamp = int64(for: key) else { return nil }
        return Date(timeIntervalSince1970: TimeInterval(timestamp) / 1000.0)
    }
    
    // MARK: - 64位整数（处理大数字）
    
    func int64(for key: String) -> Int64? {
        guard let value = self[key] else { return nil }
        
        if let intValue = value as? Int64 {
            return intValue
        } else if let intValue = value as? Int {
            return Int64(intValue)
        } else if let stringValue = value as? String,
                  let intValue = Int64(stringValue) {
            return intValue
        }
        return nil
    }
    
    // MARK: - 字典和数组
    
    func dictionary(for key: String) -> [String: Any]? {
        return self[key] as? [String: Any]
    }
    
    func array(for key: String) -> [Any]? {
        return self[key] as? [Any]
    }
    
    func stringArray(for key: String) -> [String]? {
        return self[key] as? [String]
    }
    
    // MARK: - 解码器风格（类似JSONDecoder）
    
    func decode<T>(_ type: T.Type, for key: String) -> T? {
        return self[key] as? T
    }
    
    func decodeIfPresent<T>(_ type: T.Type, for key: String) -> T? {
        return self[key] as? T
    }
}
