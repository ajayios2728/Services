//
//  ViewModel.swift
//  InterviewTask
//
//  Created by SCT on 29/12/25.
//

import Foundation
import ServicesSampleData
import Combine
import SwiftUICore


@MainActor
final class ServiceListViewModel: ObservableObject {

    @Published var searchText: String = ""
    @Published private(set) var filteredServices: [Service] = []

    private var services: [Service] = SampleData.generateServices(count: 20)

    private var cancellables = Set<AnyCancellable>()

    init() {
        setupSearchPipeline()
        filteredServices = services
    }        
    
    private func setupSearchPipeline() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .map { [weak self] text in
                guard let self = self else { return [] }
                return self.filterServices(text: text)
            }
            .assign(to: &$filteredServices)
    }

    private func filterServices(text: String) -> [Service] {
        guard !text.isEmpty else { return services }

        return services.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.customerName.localizedCaseInsensitiveContains(searchText) ||
            $0.status.rawValue.localizedCaseInsensitiveContains(searchText) ||
            $0.priority.rawValue.localizedCaseInsensitiveContains(searchText)
        }
    }

    
    func refresh() async {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        services = SampleData.generateServices()
        filteredServices = services
    }


}



extension ServiceStatus {

    var color: Color {
        switch self {
        case .active:
            return .blue
        case .scheduled:
            return .orange
        case .inProgress:
            return .purple
        case .completed:
            return .green
        case .urgent:
            return .red
        }
    }
}
