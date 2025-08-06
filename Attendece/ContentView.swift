//
//  ContentView.swift
//  Attendece
//
//  Created by Nakhul Krishna on 05/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
           
                           
            VStack {
                CustomAppBar(userName: "Nakhul Krishna")
                VStack {
                    HStack {
                        CheckinStatus(iconName: "circle-arrow", label: "Check In", subLabel: "Early", time: "8:30")

                        CheckinStatus(iconName: "circle-arrow", label: "Check In", subLabel: "Early", time: "8:30")

                    }
                    
                    HStack {
                        CheckinStatus(iconName: "circle-arrow", label: "Check In", subLabel: "Early", time: "8:30")
                        
                        CheckinStatus(iconName: "circle-arrow", label: "Check In", subLabel: "Early", time: "8:30")


                    }
                }.padding()
                
                Spacer()
            }
        }
       
    }
}

#Preview {
    ContentView()
}

struct CheckinStatus: View {
    var iconName: String
       var label: String
       var subLabel: String
       var time: String
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color.gray.opacity(0.1))
            .frame(width: .infinity, height: 120)
            .overlay(
                VStack (alignment: .leading){
                    HStack {
                        Image(iconName)
                            .resizable()
                            .frame(width: 35, height: 35)
                        VStack (alignment: .leading){
                            Text(label)
                                .foregroundColor(.black)
                                .font(.title2)
                                .bold()
                            Text(subLabel)
                                .foregroundColor(.gray)
                                .font(.footnote)
                                .bold()
                        }
                        
                        
                    }
                    Spacer()
                    
                    Text(time)
                        .foregroundColor(.black)
                        .font(.system(size: 30))
                        .bold()
                }.padding()
                
            )
    }
}
