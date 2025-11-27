//
//  Composition.swift
//  PropertyWrapperDemo
//
//  Created by Itsuki on 2025/11/27.
//

import SwiftUI
import Playgrounds

// MARK: Chaining property wrappers (Wrapper Composition)
//
// General steps:
// 1. Define a protocol with two functions. One for converting self to String or Data, and one for initializing self from the same type.
// 2. Change the type of the wrappedValue to the protocol.
// 3. Have the original type of the wrappedValue, as well as all those custom property wrappers that use  this type as the wrappedValue type to conform to the protocol.


// String or Data will be a good choice because anything that conforms to Codable can be converted to those
private protocol PropertyWrapperable {
    func toString() -> String
    static func fromString(_ string: String) -> Self
}

@propertyWrapper
private struct UpperCase<T: PropertyWrapperable> {
    private var text: String = ""
    
    init(wrappedValue: T) {
        self.wrappedValue = wrappedValue
    }
    
    var wrappedValue: T {
        get { return T.fromString(text) }
        set {
            let newValue = newValue.toString()
            text = newValue.localizedUppercase
        }
    }
}

extension UpperCase: PropertyWrapperable {
    static func fromString(_ string: String) -> UpperCase<T> {
        Self(wrappedValue: T.fromString(string))
    }
    
    func toString() -> String {
        self.wrappedValue.toString()
    }
}


@propertyWrapper
private struct SpaceBetween<T: PropertyWrapperable> {
    private var text: String = ""
    
    init(wrappedValue: T) {
        self.wrappedValue = wrappedValue
    }
    
    var wrappedValue: T {
        get { return T.fromString(text) }
        set {
            let newValue = newValue.toString()
            text = Array(newValue).map({String($0)}).joined(separator: " ").toString()
        }
    }
}

extension SpaceBetween: PropertyWrapperable {
    static func fromString(_ string: String) -> SpaceBetween<T> {
        Self(wrappedValue: T.fromString(string))
    }
        
    func toString() -> String {
        self.wrappedValue.toString()
    }
}


extension String: PropertyWrapperable {
    static func fromString(_ string: String) -> String {
        return string
    }
    func toString() -> String {
        self
    }
}


#Playground {
    @UpperCase @SpaceBetween var text = "itsuki" // I   T   S   U   K   I
}
