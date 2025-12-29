//
//  ServiceDetailsView.swift
//  InterviewTask
//
//  Created by SCT on 29/12/25.
//

import SwiftUI
import ServicesSampleData
import MapKit

struct ServiceDetailsView: View {
    
    var ServiceModel: Service

    var body: some View {
        
        VStack(alignment: .leading) {
            ScrollView(.vertical, showsIndicators: false) {
                
                ServiceMapView(address: ServiceModel.location)
                    .frame(height: ScreenWidth / 2.5)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                
                VStack(alignment: .leading, spacing: 15) {
                    
                    //MARK: Title
                    HStack {
                        Text(ServiceModel.title)
                            .foregroundStyle(.black)
                            .font(.system(size: 18, weight: .bold))

                        Spacer()
                                                
                        HStack {
                            RoundedRectangle(cornerRadius: 5, style: .continuous)
                                .fill(ServiceModel.status.color.opacity(0.20))
                                .frame(width: ScreenWidth / 25, height: ScreenWidth / 25)

                            Text(ServiceModel.status.rawValue)
                                .foregroundStyle(ServiceModel.status.color)
                                .font(.system(size: 14, weight: .regular))

                        }
                        .padding(.vertical, 7)
                        .padding(.horizontal, 9)
                        .ElevateView(cornerRadius: 100, color: ServiceModel.status.color.opacity(0.10))


                    }

                    //MARK: Customer
                    HStack(alignment: .top, spacing: 5) {
                        AppThemeIcon(imageName: .userCircle, Width: ScreenWidth / 14, Height: ScreenWidth / 14)
                        
                        VStack(alignment: .leading) {
                            Text("Customer")
                                .foregroundStyle(.black)
                                .font(.system(size: 15, weight: .bold))
                            
                            Text(ServiceModel.customerName)
                                .foregroundStyle(.gray)
                                .font(.system(size: 14, weight: .regular))
                            
                        }
                        
                        Spacer()
                    }
                    
                    //MARK: Describtion
                    HStack(alignment: .top, spacing: 5) {
                        AppThemeIcon(imageName: .notes, Width: ScreenWidth / 14, Height: ScreenWidth / 14)
                        
                        VStack(alignment: .leading) {
                            Text("Describtion")
                                .foregroundStyle(.black)
                                .font(.system(size: 15, weight: .bold))
                            
                            Text(ServiceModel.description)
                                .foregroundStyle(.gray)
                                .font(.system(size: 14, weight: .regular))
                            
                        }
                        
                        Spacer()
                    }
                    
                    //MARK: Scheduled Time
                    HStack(alignment: .top, spacing: 5) {
                        AppThemeIcon(imageName: .clockHour4, Width: ScreenWidth / 14, Height: ScreenWidth / 14)
                        
                        VStack(alignment: .leading) {
                            Text("Scheduled Time")
                                .foregroundStyle(.black)
                                .font(.system(size: 15, weight: .bold))
                            
                            
                            let StrDate = ConvertDateAndTime(ServiceModel.scheduledDate)
                            
                            Text(StrDate)
                                .foregroundStyle(.gray)
                                .font(.system(size: 14, weight: .regular))
                            
                        }
                        
                        Spacer()
                    }
                    
                    //MARK: Location
                    HStack(alignment: .top, spacing: 5) {
                        AppThemeIcon(imageName: .mapPin, Width: ScreenWidth / 14, Height: ScreenWidth / 14)
                        
                        VStack(alignment: .leading) {
                            Text("Location")
                                .foregroundStyle(.black)
                                .font(.system(size: 15, weight: .bold))
                            
                            Text(ServiceModel.location)
                                .foregroundStyle(.gray)
                                .font(.system(size: 14, weight: .regular))
                            
                        }
                        
                        Spacer()
                    }
                    
                    //MARK: Service Notes
                    HStack(alignment: .top, spacing: 5) {
                        AppThemeIcon(imageName: .message2, Width: ScreenWidth / 14, Height: ScreenWidth / 14)
                        
                        VStack(alignment: .leading) {
                            Text("Service Notes")
                                .foregroundStyle(.black)
                                .font(.system(size: 15, weight: .bold))
                            
                            Text(ServiceModel.serviceNotes)
                                .foregroundStyle(.gray)
                                .font(.system(size: 14, weight: .regular))
                            
                        }
                        
                        Spacer()
                    }
                    
                }
                
            }
            .padding()
            
        }
        .navigationTitle("Service Detail")
        .navigationBarTitleDisplayMode(.inline)
        
        
        
    }
    
    
}

//#Preview {
//    ServiceDetailsView()
//}




struct ServiceMapView: View {

    let address: String

    @State private var position: MapCameraPosition = .automatic
    @State private var coordinate: CLLocationCoordinate2D?

    var body: some View {
        Map(position: $position) {
            if let coordinate {
                Annotation(address, coordinate: coordinate) {
                    AppThemeIcon(imageName: .mapPin)
                }

            }
        }
        .onAppear {
            geocodeAddress(address)
        }
    }

    private func geocodeAddress(_ address: String) {
        CLGeocoder().geocodeAddressString(address) { placemarks, _ in
            guard
                let location = placemarks?.first?.location
            else { return }

            coordinate = location.coordinate
            position = .region(
                MKCoordinateRegion(
                    center: location.coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
            )
        }
    }
}



