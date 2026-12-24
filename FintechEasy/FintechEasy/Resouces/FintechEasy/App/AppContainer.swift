//
//  AppContainer.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import Foundation

@MainActor
final class AppContainer {

    // MARK: - Data Sources

    private let customerRemoteDataSource:
        CustomerRemoteDataSource

    private let accountDataSource:
        MockAccountDataSource

    private let authenticationDataSource:
        MockAuthenticationDataSource

    // MARK: - Repositories

    private let customerRepository: CustomerRepository
    private let accountRepository: AccountRepository
    private let authenticationRepository: AuthenticationRepository

    // MARK: - Use Cases

    let loginUseCase: LoginUseCase
    let logoutUseCase: LogoutUseCase
    let fetchCustomerUseCase: FetchCustomerUseCase
    let fetchAccountsUseCase: FetchAccountsUseCase

    init() {
        let customerRemote = CustomerRemoteDataSourceImpl()
        let accountLocal = MockAccountDataSource()
        let authenticationLocal = MockAuthenticationDataSource()

        self.customerRemoteDataSource = customerRemote
        self.accountDataSource = accountLocal
        self.authenticationDataSource = authenticationLocal

        let customerRepo = CustomerRepositoryImpl(
            remoteDataSource: customerRemote
        )

        let accountRepo = AccountRepositoryImpl(
            dataSource: accountLocal
        )

        let authRepo = AuthenticationRepositoryImpl(
            dataSource: authenticationLocal
        )

        self.customerRepository = customerRepo
        self.accountRepository = accountRepo
        self.authenticationRepository = authRepo

        self.loginUseCase = LoginUseCase(
            repository: authRepo
        )

        self.logoutUseCase = LogoutUseCase(
            repository: authRepo
        )

        self.fetchCustomerUseCase = FetchCustomerUseCase(
            repository: customerRepo
        )

        self.fetchAccountsUseCase = FetchAccountsUseCase(
            repository: accountRepo
        )
    }

    func makeLoginViewModel(
        onLoginSuccess: @escaping () -> Void
    ) -> LoginViewModel {
        LoginViewModel(
            loginUseCase: loginUseCase,
            onLoginSuccess: onLoginSuccess
        )
    }

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            fetchCustomerUseCase: fetchCustomerUseCase,
            fetchAccountsUseCase: fetchAccountsUseCase
        )
    }

    func makeSessionViewModel() -> SessionViewModel {
        SessionViewModel(logoutUseCase: logoutUseCase)
    }
}
