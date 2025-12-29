//
//  ServiceMainView.swift
//  InterviewTask
//
//  Created by SCT on 29/12/25.
//

import Foundation
import SwiftUI
import ServicesSampleData


struct ServiceMainView: View {
    
    @StateObject var ServiceVM = ServiceListViewModel()

    var body: some View {
        
        let Model = ServiceVM.filteredServices
        
        NavigationStack {
            VStack {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack {
                        ForEach(Model.indices, id: \.self) { Index in
                            NavigationLink(value: Model[Index]) {
                                ServiceListCell(ServiceModel: Model[Index])
                            }
                        }
                        
                    }
                    
                }
                .refreshable {
                    await ServiceVM.refresh()
                }

                
            }
            .navigationTitle("Services")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: Service.self) { service in
                ServiceDetailsView(ServiceModel: service)
            }

        }
        .searchable(text: $ServiceVM.searchText)
        
    }
}

//#Preview {
//    ServiceMainView()
//}
