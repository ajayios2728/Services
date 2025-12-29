//
//  ServiceListCell.swift
//  InterviewTask
//
//  Created by SCT on 29/12/25.
//

import Foundation
import SwiftUI
import ServicesSampleData


struct ServiceListCell: View {
    
    var ServiceModel: Service
    
    var body: some View {
                
        VStack(alignment: .leading, spacing: 10) {
            
            //MARK: Title
            HStack {
                Text(ServiceModel.title)
                    .foregroundStyle(.black)
                    .font(.system(size: 18, weight: .bold))
                
                Spacer()
                                
                Circle()
                    .fill(ServiceModel.status.color)
                    .frame(width: ScreenWidth / 38, height: ScreenWidth / 38)
                    
            }
            
            //MARK: CustomerName
            HStack(spacing: 5) {
                AppThemeIcon(imageName: .userCircle)
                                
                Text(ServiceModel.customerName)
                    .foregroundStyle(.gray)
                    .font(.system(size: 14, weight: .regular))
                
                Spacer()
            }
            
            //MARK: Description
            HStack(spacing: 5) {
                AppThemeIcon(imageName: .notes)
                Text(ServiceModel.description)
                    .foregroundStyle(.gray)
                    .font(.system(size: 14, weight: .regular))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                
                Spacer()

            }
            
            //MARK: ScheduledDate
            HStack {
                HStack {
                    RoundedRectangle(cornerRadius: 5, style: .continuous)
                        .fill(ServiceModel.status.color.opacity(0.20))
                        .frame(width: ScreenWidth / 25, height: ScreenWidth / 25)

                    Text(ServiceModel.status.rawValue)
                        .foregroundStyle(ServiceModel.status.color)
                        .font(.system(size: 14, weight: .semibold))

                }
                .padding(.vertical, 7)
                .padding(.horizontal, 9)
                .ElevateView(cornerRadius: 100, color: ServiceModel.status.color.opacity(0.10))
                
                Spacer()
                
                let StrDate = ConvertDateAndTime(ServiceModel.scheduledDate)
                
                Text(StrDate)
                    .foregroundStyle(.gray)
                    .font(.system(size: 14, weight: .regular))

            }
            
            
            
        }
        .padding()
        .frame(width: ScreenWidth - 30)
        .ElevateView(cornerRadius: 20)
        .padding(5)
        
        
        
    }
}

//#Preview {
//    ServiceListCell()
//}

