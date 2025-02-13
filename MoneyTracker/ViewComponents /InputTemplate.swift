//
//  InputField.swift
//  MoneyTracker
//
//  Created by Ghaith Alsamrah on 2025-02-02.
//

import SwiftUI


//LosslessStringConvertible has to be used otherwise the compiler would start bitching
struct InputTemplate <T: LosslessStringConvertible>: View {
    var title: String
    let font = FontStyle()
    @Binding var value: T
    
    
    init (title: String, value: Binding <T>){
        self.title = title
        self._value = value
    }
    var body: some View {
        
        
        HStack{
            Text (title)
                .font(Font.custom(font.fontStyle, size: 18))
            
                TextField("", text: Binding(
                    get: { String(value)},
                    set: { newValue in
                        if let convertedValue = T(newValue) {
                            value = convertedValue
                        }
                    }
                ))
                    .multilineTextAlignment(.center)
                    .font(Font.custom(font.fontStyle, size: 18))
                    
            
            
        }
        .padding()
        .frame(width: UIScreen.main.bounds.width * 0.9)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
    }
}

#Preview {
    InputTemplate(title: "name:", value: .constant("test"))
    
}
