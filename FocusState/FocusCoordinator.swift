//
//  FocusCoordinator.swift
//  
//
//  Created by Sergey Tristan on 02.06.2026.
//


import SwiftUI
import Observation

@MainActor
@Observable
final class FocusCoordinator {
    var active: Field? = nil
    
    func resign() {
        active = nil
    }
}

enum Field: Hashable {
    case title, details, date
}


struct ManagedFocusModifier: ViewModifier {
    @Environment(FocusCoordinator.self) private var focus
    @FocusState private var focusedField: Field?
    
    let field: Field
    
    func body(content: Content) -> some View {
        content
            .focused($focusedField, equals: field)
            .onChange(of: focusedField) {_ , newValue in
                guard newValue == field else { return }
                focus.active = newValue
            }
            .onChange(of: focus.active) {_ , newValue in
                guard newValue != focusedField else { return }
                focusedField = newValue
            }
    }
}
/// Apply to item should be focused
extension View {
    func managedFocus(_ field: Field) -> some View {
        modifier(ManagedFocusModifier(field: field))
    }
}


struct ResignFocusModifier: ViewModifier {
    @Environment(FocusCoordinator.self) private var focusHandler
    
    func body(content: Content) -> some View {
        content
            .background {
                Color.clear
                    .contentShape(Rectangle())
                    .onTapGesture {
                        print("Tap fired")
                        focusHandler.resign()
                    }
            }
    }
}

/// Apply to container to handle out of focusabe item tap
extension View {
    func resignFocusOnTap() -> some View {
        modifier(ResignFocusModifier())
    }
}

