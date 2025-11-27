//
//  ProjectedValue.swift
//  PropertyWrapperDemo
//
//  Created by Itsuki on 2025/11/27.
//

import SwiftUI
import Playgrounds


@propertyWrapper
private struct PrefixedUpperCaseWithProjection {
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
    
    var projectedValue: PrefixedUpperCaseWithProjection {
        return self
    }
}


#Playground {
    @PrefixedUpperCaseWithProjection(3) var text4: String = "itsuki"
    var _: PrefixedUpperCaseWithProjection = $text4
}
