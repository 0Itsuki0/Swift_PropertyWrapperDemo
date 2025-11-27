//
//  Basic.swift
//  PropertyWrapperDemo
//
//  Created by Itsuki on 2025/11/27.
//

import Foundation
import Playgrounds

// basic
@propertyWrapper
private struct UpperCase {
    private var text: String = ""
    
    init(_ text: String) {
        // setting wrappedValue instead of text so that we don't have to call localizedUppercase again here.
        self.wrappedValue = text
    }
    
    init(wrappedValue: String) {
        // setting wrappedValue instead of text so that we don't have to call localizedUppercase again here.
        self.wrappedValue = wrappedValue
    }
    
    var wrappedValue: String {
        get { return text }
        set { text = newValue.localizedUppercase }
    }
}

@propertyWrapper
private struct UpperCase2 {
    // we don't have to mark the wrappedValue a private(set) because Swift will automatically use the initializer instead of trying to set the property directly
    private(set) var wrappedValue: String {
        didSet {
            wrappedValue = wrappedValue.localizedUppercase
        }
    }
    
    // if we don't have this initializer, the property we set on initialization will not be uppercased because didSet is only applied after a value or object if fully initialized.
    init(wrappedValue: String) {
        self.wrappedValue = wrappedValue.localizedUppercase
    }
}


// Multiple properties for controlling how the wrapped value should be returned
@propertyWrapper
private struct PrefixedUpperCase {
    private var maxCharCount: Int
    private var text: String = ""

    var wrappedValue: String {
        get { return text }
        set { text =  String(newValue.prefix(self.maxCharCount)).localizedUppercase }
    }

    init(wrappedValue: String, _ maxCharCount: Int = 5) {
        self.maxCharCount = maxCharCount
        self.wrappedValue = wrappedValue
    }
}

#Playground(body: {
    @UpperCase var text1 = "itsuki"
    @UpperCase("itsuki") var text2: String
    @UpperCase(wrappedValue: "itsuki") var text3: String
    
    @PrefixedUpperCase(3) var text4: String = "itsuki"
})
