//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Kai Becker on 02.09.24.
//

import SwiftUI

struct SmartHomeView: View {
    @State var input: String = ""
    @State var textoutput: String = ""
    var body: some View {
        VStack{
            HStack{
                Spacer()
                TextField("Text hier eingeben...", text: $input)
                    .padding(10)
                    .border(.black)
                    .foregroundColor(.primary)
                    .background(Color.white)
                    .cornerRadius(10)
                Button(action: { textoutput = input
                }, label: 
                        { Image(systemName: "plus.app")
                        .resizable()
                        .frame(width: 40, height: 40)
                })
            }
            Text(textoutput)
            Spacer()

        }
        .background(LinearGradient(gradient: Gradient(colors: [Color(red: 0.1, green: 0.2, blue: 0.5), Color(.systemGray4), Color(.systemGray5)]),startPoint: .top,endPoint: .bottom))
        
    }
    
}

#Preview {
    SmartHomeView()
}
