import ComposableArchitecture
import XCTest

@testable import RepoReporter

class RepoReporterTests: XCTestCase {
    let testScheduler = DispatchQueue.test

    var testRepositories: [RepositoryModel] {
        [
            RepositoryModel(
                name: "Repo 1",
                description: "This is the first repo.",
                stars: 5,
                forks: 5,
                language: "Swift"),
        ]
    }

    func testFavoriteButtonTapped() {
        let store = createTestStore()
        guard let testRepo = testRepositories.first else {
            fatalError("Error in test setup")
        }
        store.send(.favoriteButtonTapped(testRepo)) { state in
            state.favoriteRepositories.append(testRepo)
        }
    }

    func testOnAppear() {
        let store = createTestStore()
        
        store.send(.onAppear)
        
        testScheduler.advance()
        store.receive(.dataLoaded(.success(testRepositories))) { state in
          state.repositories = self.testRepositories
        }
    }

    private func createTestStore() -> TestStore<RepositoryState, RepositoryState, RepositoryAction, RepositoryAction, SystemEnvironment<RepositoryEnvironment>> {
        TestStore(
            initialState: RepositoryState(),
            reducer: repositoryReducer,
            environment: SystemEnvironment(
                environment: RepositoryEnvironment(repositoryRequest: testRepositoryEffect),
                mainQueue: { self.testScheduler.eraseToAnyScheduler() },
                decoder: { JSONDecoder() }
            )
        )
    }

    private func testRepositoryEffect(decoder: JSONDecoder) -> Effect<[RepositoryModel], APIError> {
        return Effect(value: testRepositories)
    }
}
