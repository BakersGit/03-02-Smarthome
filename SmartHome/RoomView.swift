//
//  RoomView.swift
//  SmartHome
//
//  Created by Kai Becker on 02.09.24.
//

import SwiftUI

struct RoomView: View {
    
    @Binding var active: Bool
    
    var body: some View {
        VStack{
            HStack{ 
                Button(action: {
                active = false}) 
                {Image(systemName: "arrow.down.app")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.black)
                    .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(LinearGradient(gradient: Gradient(colors: [Color(red: 0.1, green: 0.2, blue: 0.6), Color(.systemGray4), Color(.systemGray5)]),startPoint: .top,endPoint: .bottom))
        }
    }
}

#Preview {
    RoomView(active: .constant(true))}
